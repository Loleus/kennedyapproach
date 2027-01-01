// Kennedy Approach — ONE native React menu panel before
// playing: skill level + airport offers + Demo flight / Replay
// from disk, plus Audio and Graphics views inside the same
// panel (Sound/Volume/UI-Radio-Alarm + MOS chip profile;
// Fullscreen/Scale + full CRT raster settings with loco
// presets and C64 palettes — persisted in localStorage).  Everything
// is a real DOM button (the session's ground rule: everything
// chosen from the native web menu in React/JavaScript).  No
// sequential panels, no draggable windows, no raster menu
// screens.  Panel/button/section styling is the Locomotion
// menu system copied token-for-token from Loleus/locomotionpwa
// (.wwrap/.wcard/.wopt/.wbtn/.wsel/.toggle, Chelsea Market) —
// see App.css.  Locomotion descends from Kennedy Approach, so
// its menu system is the reference here; the Wozzle tokens were
// tried first and reverted at the author's direction.
// The canvas shows the title picture behind the menu and the
// radar during a shift; EVALUATION after the shift uses the
// same panel.  Keyboard shortcuts mirror the buttons.
//
// Career logic is 6.PRG BASIC (l20 RK=1 per run; l100-160 options;
// l500-549 offers; l599-622 evaluation/pay; l700-751 eval options):
//   SK$(1..5)/T%(1..5) = TRAINEE 1h, GRAVEYARD 4h, AFTERNOON 13h,
//   MORNING 8h, PRIME TIME 5h; AR$(1..5) = ATL, FTW, DEN, DCA, NYC.
//   GS = RK+6, SL = (RK+1)*6000/yr.  MN (career total) starts at 0
//   when a new career begins (l160) and accumulates SL/12 + bonus
//   per shift.  Nothing persists between runs — the original
//   keeps the career in memory only.

import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { TITLE_PIC, RADARS } from './port/assets';
import { KennedyRadar, type ReplayEvent } from './port/sim';
import {
  offerRange, offerSkill, salaryMoOfRk,
  AIRPORT_NAMES, type EvalScreenData,
} from './port/menus';
import { W, H, type VicRegs } from './port/vic';
import {
  CrtRenderer,
  crtFallbackFilter, crtFallbackBackgrounds,
} from './port/crt';
import { sid } from './audio/sid';
import { DEFAULT_SETTINGS, loadSettings, SETTINGS_KEY, type Settings } from './app/settings';
import { useMenuFlow, type Phase, type MenuView } from './app/useMenuFlow';
import { useIntroPaint } from './app/useIntroPaint';
import { useGameKeys } from './app/useGameKeys';
import { useStageLoop } from './app/useStageLoop';
import { savedCareer, saveCareer } from './app/career';
import { LanguageSwitcher } from './components/LanguageSwitcher';
import { MenuBoard } from './menu/MenuBoard';
import { MainView, RulesView, AudioView, GraphicsView, EvalCard } from './menu/MenuViews';
import { translate } from './i18n';
import './App.css';


interface HudSnap { paused: boolean; demo: boolean; turbo: boolean }

interface ShiftMeta { airportIdx: number; skill: number; rk: number; seedByte?: number }
interface SavedShift extends ShiftMeta { events: ReplayEvent[] }

// title picture frame (bitmap screen dump)
function buildTitleFrame(): { mem: Uint8Array; color: Uint8Array; regs: VicRegs } {
  const mem = new Uint8Array(65536);
  mem.set(TITLE_PIC.mem, TITLE_PIC.bank);
  return {
    mem,
    color: Uint8Array.from(TITLE_PIC.color),
    regs: {
      ctrl1: TITLE_PIC.ctrl1, ctrl2: TITLE_PIC.ctrl2, bg: TITLE_PIC.bg,
      bankBase: TITLE_PIC.bank, screenRel: TITLE_PIC.screenRel, charsetRel: TITLE_PIC.charsetRel,
    },
  };
}

export default function App() {
  const canvasRef = useRef<HTMLCanvasElement>(null);
  const screenwrapRef = useRef<HTMLDivElement>(null);
  const offRef = useRef<HTMLCanvasElement | null>(null);
  const imgRef = useRef<ImageData | null>(null);
  const crtRef = useRef<CrtRenderer | null>(null);
  const glCanvasRef = useRef<HTMLCanvasElement | null>(null);
  const radarRef = useRef<KennedyRadar | null>(null);
  const endShiftRef = useRef<(completed?: boolean) => void>(() => {});
  const exitDemoRef = useRef<() => void>(() => {});
  const planeDragRef = useRef<{ startX: number; startY: number } | null>(null);
  const wheelThrottleRef = useRef(0);
  const fileRef = useRef<HTMLInputElement>(null);
  const appRef = useRef<HTMLDivElement>(null);

  const [phase, setPhase] = useState<Phase>('menu');
  const phaseRef = useRef<Phase>('menu');
  phaseRef.current = phase;
  const flow = useMenuFlow({ phase, setPhase });
  const { stageReady, stageReadyRef, setStageGate, motionOpen, setMotionOpen, motionSwap, wallpaperVisible, wallpaperExiting,
    boardHidden, introUnderlay, introUnderlayModeRef, introStep, setIntroStep, previewSeed,
    introImgsRef, introStartRef, introStepRef, introUnderlayRef,
    openMenuMotion, menuTransition,
    bootReady, beginIntro, skipIntroTransition, exitTitle } = flow;
  const settingsRef = useRef<Settings>(DEFAULT_SETTINGS);

  // Present the offscreen frame on the visible canvas (+ CRT pass).
  // Shared by the render loop and by the pre-render in startShift /
  // startIntro: like Locomotion, the first visible frame is ALWAYS a
  // fully rendered one — nothing flashes unrendered (or CRT-less) first.
  const presentFrame = useCallback(() => {
    const canvas = canvasRef.current;
    const off = offRef.current;
    if (!canvas || !off) return;
    const ctx = canvas.getContext('2d');
    if (!ctx) return;
    const st = settingsRef.current;
    ctx.imageSmoothingEnabled = false;
    ctx.drawImage(off, 0, 0, canvas.width, canvas.height);
    const crt = crtRef.current;
    const glCanvas = glCanvasRef.current;
    // loco scene mapping + applyVisibility activity formulas
    const master = st.crtEnabled || st.crtPalette !== 'current';
    const crtActive = st.crtEnabled && (st.crtIntensity > 0.005 || st.crtColorMode !== 'color');
    const paletteActive = st.crtPalette !== 'current' && st.crtColorMode === 'color';
    const active = master && (crtActive || paletteActive);
    if (crt && glCanvas && crt.available && active) {
      glCanvas.style.display = 'block';
      glCanvas.style.imageRendering = st.crtAntialiasing ? 'auto' : 'pixelated';
      crt.draw(off, {
        // loco scene mapping: enabled = crtEnabled || palette != current,
        // effectsEnabled = crtEnabled (see crt.ts / crtShader.ts source)
        enabled: st.crtEnabled || st.crtPalette !== 'current',
        effectsEnabled: st.crtEnabled,
        antialiasing: st.crtAntialiasing,
        colorMode: st.crtColorMode,
        palette: st.crtPalette,
        rasterWidth: st.crtRasterWidth,
        intensity: st.crtIntensity,
        c64PixelSize: Math.max(2, (canvas.clientWidth || 960) / 320),
      });
    } else {
      if (glCanvas) glCanvas.style.display = 'none';
      // loco: CSS filter fallback only when WebGL is unavailable
      canvas.style.filter = crt?.available ? '' : crtFallbackFilter(master, st.crtColorMode);
    }
  }, []);

  // career state (6.PRG: RK/MN in memory only)
  const saved = savedCareer(); // career restored from localStorage (if any)
  const [rk, setRk] = useState(saved.rk);
  const rkRef = useRef(saved.rk);
  const careerRef = useRef(saved.mn);
  const [careerTotal, setCareerTotal] = useState(saved.mn);
  const [skillDigit, setSkillDigit] = useState(saved.active ? Math.max(1, Math.min(5, saved.rk)) : 1); // selected skill level (RK candidate)
  const careerActiveRef = useRef(saved.active);           // a career is in progress (MN kept)
  const [careerActive, setCareerActive] = useState(saved.active); // UI mirror of careerActiveRef
  const [offerSel, setOfferSel] = useState(1);     // highlighted offer (1-based airport)
  const [hud, setHud] = useState<HudSnap | null>(null);
  useEffect(() => { // pause: the modal slides in (and hides the game)
    if (phase !== 'radar') return;
    if (hud?.paused) openMenuMotion(true);
    else setMotionOpen(false);
  }, [phase, hud?.paused, openMenuMotion]);
  const [evalData, setEvalData] = useState<EvalScreenData | null>(null);
  const [evalSel, setEvalSel] = useState(1);
  const [menuView, setMenuView] = useState<MenuView>('main');
  const switchMenuView = useCallback((v: MenuView) => { menuTransition(() => setMenuView(v), { swap: true }); }, [menuTransition]);
  const [menuDrop, setMenuDrop] = useState<'level' | 'airport' | null>(null);
  const [glOk, setGlOk] = useState(false);
  const [fbStyle, setFbStyle] = useState<{ backgroundImage: string; backgroundSize: string; backgroundPosition: string } | null>(null);
  const [settings, setSettings] = useState<Settings>(loadSettings);
  const [isFs, setIsFs] = useState(false);

  const shiftMetaRef = useRef<ShiftMeta>({ airportIdx: 0, skill: 1, rk: 1 });
  const lastShiftRef = useRef<SavedShift | null>(null);
  const isReplayRef = useRef(false);
  const replayFromFileRef = useRef(false); // loaded from disk -> back to menu after (l217)

  const titleFrame = useMemo(() => buildTitleFrame(), []);
  const { introCanvasRef, introGlCanvasRef, introGlOk } = useIntroPaint({
    phase, introUnderlay, introStep, introUnderlayModeRef,
    introImgsRef, titleFrame, settings,
  });

  const pollHud = useCallback(() => {
    const r = radarRef.current;
    const next = r ? { paused: r.paused, demo: r.demo, turbo: r.turbo } : null;
    // No-change guard: the 120 ms poll must not re-render the tree
    // when nothing changed (steady-state jank/crackle source).
    setHud((prev) => {
      if (prev === next) return prev;
      if (prev && next && prev.paused === next.paused && prev.demo === next.demo && prev.turbo === next.turbo) return prev;
      return next;
    });
  }, []);

  useEffect(() => {
    if (phase !== 'radar') return;
    pollHud();
    const iv = setInterval(pollHud, 120);
    return () => clearInterval(iv);
  }, [phase, pollHud]);

  const updateSettings = useCallback((patch: Partial<Settings>) => {
    setSettings((s) => ({ ...s, ...patch }));
  }, []);

  const toggleMute = useCallback(() => {
    setSettings((s) => ({ ...s, muted: !s.muted }));
  }, []);

  // apply + persist Audio/Graphics settings
  useEffect(() => {
    settingsRef.current = settings;
    sid.setMuted(settings.muted);
    sid.setVolume(settings.volume);
    sid.uiEnabled = settings.uiSounds;
    sid.radioEnabled = settings.radioSounds;
    sid.gameEnabled = settings.gameSounds;
    sid.setProfile(settings.sidProfile);
    try { localStorage.setItem(SETTINGS_KEY, JSON.stringify(settings)); } catch { /* private mode */ }
  }, [settings]);

  const toggleFullscreen = useCallback(() => {
    if (document.fullscreenElement) {
      void document.exitFullscreen().catch(() => {});
    } else {
      void appRef.current?.requestFullscreen().catch(() => {});
    }
  }, []);

  useEffect(() => {
    const onFs = () => setIsFs(!!document.fullscreenElement);
    document.addEventListener('fullscreenchange', onFs);
    return () => document.removeEventListener('fullscreenchange', onFs);
  }, []);

  // CSS CRT fallback geometry (loco updateCssFallbackStyle): pitch
  // in CSS px from the actual displayed canvas width
  useEffect(() => {
    const measure = () => {
      const w = Math.min(window.innerWidth || 960, (window.innerHeight || 600) * 1.6);
      setFbStyle(crtFallbackBackgrounds({
        rasterWidth: settings.crtRasterWidth,
        intensity: settings.crtIntensity,
        c64PixelSize: Math.max(2, w / 320),
      }));
    };
    measure();
    window.addEventListener('resize', measure);
    return () => window.removeEventListener('resize', measure);
  }, [settings.crtRasterWidth, settings.crtIntensity, phase]);

  // ---- flow (6.PRG career in one menu panel) ----
  const enterMenu = useCallback((mode: 'new' | 'continue' | 'keep') => {
    sid.clear();
    if (mode === 'new') {
      // l722/l160: restart -> OPTIONS with MN=0; the next START defines
      // a fresh career from the level picked there (default 1)
      careerActiveRef.current = false;
      setCareerActive(false);
      setSkillDigit(1);
      saveCareer(rkRef.current, careerRef.current, false);
    } else {
      // continue career (l751 -> offers) or demo return: keep RK/MN.
      // The level display clamps RK at 5 (l100); offers use the real RK.
      if (mode === 'continue') { careerActiveRef.current = true; setCareerActive(true); saveCareer(rkRef.current, careerRef.current, true); }
      setSkillDigit(Math.max(1, Math.min(5, rkRef.current)));
    }
    const { m1, m2 } = offerRange(mode === 'new' ? 1 : rkRef.current);
    setOfferSel((v) => Math.max(m1, Math.min(m2, v)));
    setMenuView('main');
    setPhase('menu');
  }, []);

  const startShift = useCallback((idx: number, opts?: { demo?: boolean; replaySkill?: number; replayEvents?: ReplayEvent[]; seedByte?: number }) => {
    sid.clear();
    const demo = !!opts?.demo;
    const sk = demo ? 1 : opts?.replaySkill ?? (offerSkill(rkRef.current, idx + 1) ?? 1);
    // $FB seed is raster-dependent at power-on in the original:
    // every shift — live or demo attract — draws a random byte;
    // replays pass the byte recorded in the shift (legacy files
    // fall back to $FF).  (Demo used to pin seed 0, so every page
    // reload showed the identical attract layout — user report;
    // the demo is an autonomous sim with no recorded film, so a
    // fresh byte per load is safe.)
    const seedByte = opts?.seedByte ?? (opts?.replayEvents ? undefined
      : (window.crypto?.getRandomValues(new Uint8Array(1))?.[0] ?? Math.floor(Math.random() * 256)));
    const r = new KennedyRadar(RADARS[idx], sk, demo, seedByte);
    console.log(`[KA] shift seed $FB=${r.seedByte} demo=${demo} skill=${sk}`);
    r.onEvent = (e) => {
      if (e === 'land') sid.land();
      else if (e === 'crash') sid.crash();
      else if (e === 'conflict') sid.conflict();
    };
    // original ESS spoken messages (K queue codes from the sim)
    r.onRadio = (codes) => sid.playRadio(codes);
    r.onBlip = (k) => sid.blip(k); // W SID snippet blips ($33BC newplane whistle, $448A event click)
    if (opts?.replayEvents) {
      r.replayEvents = opts.replayEvents;
      r.replaying = true;
      isReplayRef.current = true;
    } else {
      isReplayRef.current = false;
      if (!demo) r.recording = true;
    }
    shiftMetaRef.current = { airportIdx: idx, skill: sk, rk: rkRef.current, seedByte: r.seedByte };
    radarRef.current = r;
    // a replay returns to the same EVALUATION panel afterwards
    // (l800 -> GOTO 700), so keep its data; a fresh shift clears it
    if (!opts?.replayEvents) setEvalData(null);
    // loco waits for the render: the stage gate keeps the canvas
    // hidden until the loop has presented (with CRT) the first radar
    // frame and only then ungates it — so no synchronous prerender
    // here (that blocked the main thread exactly at the end of the
    // START animation: the perceived lag/flash at the transition end)
    setStageGate(false);
    setPhase('radar');
    if (demo) sid.demoStart(); else sid.confirm();
    requestAnimationFrame(pollHud);
  }, [pollHud]);

  // fly from the menu: with no career yet, START defines one from the
  // picked level (l160 MN=0). With an active career, START continues
  // it — the level is locked to RK and cannot silently reset MN;
  // a new career starts only via the explicit Nowa gra choice (l722).
  const startFromMenu = useCallback((ap1: number) => {
    if (!careerActiveRef.current) {
      const sk = skillDigit;
      rkRef.current = sk; setRk(sk);
      careerRef.current = 0; setCareerTotal(0);
      careerActiveRef.current = true;
      setCareerActive(true);
      saveCareer(sk, 0, true);
    }
    setOfferSel(ap1);
    // loco Qe: B(() => onStartBankLevel(...), {closeWallpaper:true})
    menuTransition(() => startShift(ap1 - 1, { seedByte: previewSeed }), { closeWallpaper: true, revealBoard: true });
  }, [skillDigit, startShift, menuTransition, previewSeed]);

  const exitDemo = useCallback(() => {
    // demo film ends / is interrupted -> back to the menu (l252)
    sid.clear();
    radarRef.current = null;
    setHud(null);
    enterMenu('keep');
  }, [enterMenu]);
  exitDemoRef.current = exitDemo;

  const togglePause = useCallback(() => {
    const r = radarRef.current;
    if (r) { r.paused = !r.paused; pollHud(); }
  }, [pollHud]);
  const restartShift = useCallback(() => {
    const m = shiftMetaRef.current;
    startShift(m.airportIdx, { replaySkill: m.skill });
  }, [startShift]);

  const endShift = useCallback((completed: boolean = true) => {
    const r = radarRef.current;
    if (!r) return;
    // silence speech + beeps NOW: sources scheduled seconds ahead
    // otherwise keep playing over the evaluation screen forever
    sid.clear();
    if (isReplayRef.current) {
      // replays never redo the accounting (the l800/l217 paths skip
      // l600): instant replay returns to EVALUATION (l800->700),
      // a replay loaded from disk returns to OPTIONS (l217->100)
      radarRef.current = null;
      setHud(null);
      if (replayFromFileRef.current) { replayFromFileRef.current = false; enterMenu('keep'); }
      else setPhase('eval');
      return;
    }
    // keep the recorded inputs for instant/save replay (l800/l850)
    lastShiftRef.current = {
      airportIdx: shiftMetaRef.current.airportIdx,
      skill: shiftMetaRef.current.skill,
      rk: shiftMetaRef.current.rk,
      seedByte: shiftMetaRef.current.seedByte,
      events: [...r.recorded],
    };
    // l982: CF=INT((C2+29)/30), FP=INT((V20+29)/30)
    const st = r.stats;
    const c2 = Math.round(st.conflictSec);
    const cf = Math.floor((c2 + 29) / 30);
    const fp = Math.floor((st.delayRaw + 29) / 30); // l982: FP=INT((V20+29)/30), V20 = SV$28 raw counter
    const slMo = salaryMoOfRk(shiftMetaRef.current.rk);
    // l600 runs ONCE, when the shift clock expires.  The port's
    // STOP/Esc early quit abandons the shift: no salary, no fired
    // verdict, no promotion (user bug: stop->continue farmed a
    // rank per quit because c2==0 always passes the l610 test).
    let mn = careerRef.current + (completed ? slMo : 0); // l600: MN=MN+SL/12 always
    // l600: not fired iff CR+EE+EX=0 AND CF<=1 AND FP<45
    const fired = completed && ((st.crashes + st.emergExits + st.badExits) !== 0 || cf > 1 || fp >= 45);
    let bonus = 0;
    let promotedToRk: number | null = null;
    let newRk = rkRef.current;
    if (completed && !fired) {
      if (c2 <= 30 && newRk !== 7) { newRk += 1; promotedToRk = newRk; } // l610/l615
      bonus = Math.max(0, 100 * (st.completions - fp + 2 * st.emergLandings)); // l620
      mn += bonus; // l622
    }
    if (completed) {
      careerRef.current = mn; setCareerTotal(mn);
      rkRef.current = newRk; setRk(newRk);
      saveCareer(newRk, mn, true);
    }
    setEvalData({
      crashes: st.crashes, badExits: st.badExits, emergExits: st.emergExits,
      conflictMinInt: cf, delayMinInt: fp,
      completions: st.completions, emergLandings: st.emergLandings,
      fired, promotedToRk, rk: shiftMetaRef.current.rk,
      salaryMo: slMo, bonus, careerTotal: mn,
      continueCareer: !fired, selected: 1, abandoned: !completed,
    });
    setEvalSel(1);
    radarRef.current = null;
    setHud(null);
    setPhase('eval');
    sid.fanfare(fired);
  }, []);
  endShiftRef.current = endShift;

  const saveReplay = useCallback(() => {
    const s = lastShiftRef.current;
    if (!s) { sid.deny(); return; }
    const blob = new Blob([JSON.stringify({
      v: 1, airportIdx: s.airportIdx, skill: s.skill, rk: s.rk, seedByte: s.seedByte, events: s.events,
    })], { type: 'application/json' });
    const url = URL.createObjectURL(blob);
    const a = document.createElement('a');
    a.href = url;
    a.download = 'kennedy-replay.json';
    a.click();
    URL.revokeObjectURL(url);
    sid.confirm();
  }, []);

  const evalActivate = useCallback((idx: number) => {
    const d = evalData;
    if (!d) return;
    if (idx === 1) {
      if (d.continueCareer) {
        // l751 ZV=1, AA=1 -> GOTO 500 (offers, career continues)
        sid.confirm();
        menuTransition(() => enterMenu('continue'), { swap: true });
      } else {
        // l750: AA=0, ZV=1 -> ZV=4 -> GOTO 100 (options = the menu)
        menuTransition(() => enterMenu('new'), { swap: true });
      }
    } else if (idx === 2) {
      // l800 INSTANT REPLAY
      const s = lastShiftRef.current;
      if (!s) { sid.deny(); return; }
      replayFromFileRef.current = false;
      startShift(s.airportIdx, { replaySkill: s.skill, replayEvents: s.events, seedByte: s.seedByte });
    } else if (idx === 3) {
      // l850 SAVE REPLAY (to a file; then back to eval options)
      saveReplay();
    } else if (idx === 4) {
      // RESTART ENTIRE GAME -> GOTO 100
      menuTransition(() => enterMenu('new'), { swap: true });
    }
  }, [evalData, enterMenu, saveReplay, startShift, menuTransition]);

  useGameKeys({ radarRef, phaseRef, fileRef, pollHud, exitTitle, skipIntroTransition, toggleMute,
    evalData, evalSel, setEvalSel, evalActivate, menuView, switchMenuView, offerSel, setOfferSel,
    skillDigit, setSkillDigit, startShift, startFromMenu, introUnderlayRef,
    careerActiveRef, rkRef, exitDemoRef, endShiftRef });

  useStageLoop({ canvasRef, offRef, imgRef, crtRef, glCanvasRef, radarRef, phaseRef,
    settingsRef, screenwrapRef, stageReadyRef, setStageGate, titleFrame, presentFrame, setGlOk,
    exitTitle, exitDemoRef, endShiftRef, introStartRef, introStepRef, setIntroStep });

  // ---- pointer on the radar canvas: joystick-on-aircraft ----
  const canvasPos = (e: React.PointerEvent<HTMLCanvasElement>) => {
    const rect = (e.target as HTMLCanvasElement).getBoundingClientRect();
    return { x: (e.clientX - rect.left) * W / rect.width, y: (e.clientY - rect.top) * H / rect.height };
  };
  const onCanvasPointerDown = (e: React.PointerEvent<HTMLCanvasElement>) => {
    sid.ensure();
    if (phase === 'menu' && introUnderlayRef.current) { skipIntroTransition(); return; }
    if (phase === 'title') { exitTitle(); return; } // loco intro: any press exits to menu
    if (phase !== 'radar') return; // menus are DOM buttons
    const r = radarRef.current;
    if (!r) return;
    if (r.demo) { exitDemo(); return; }
    const { x, y } = canvasPos(e);
    r.setCursorFree(x, y); // the rectangle cursor stands exactly at the press point (original joystick cursor, T $83DB) — incl. the empty airport
    const pick = r.pickNearest(x, y) ?? r.pickParkedAt(x, y);
    if (!pick) { r.select(null); r.setCursorFree(x, y); pollHud(); return; }
    r.select(pick);
    (e.target as HTMLCanvasElement).setPointerCapture(e.pointerId);
    planeDragRef.current = { startX: x, startY: y };
    r.beginFire();
    pollHud();
  };
  const onCanvasPointerMove = (e: React.PointerEvent<HTMLCanvasElement>) => {
    if (phase !== 'radar') return;
    const r = radarRef.current;
    if (!r || r.demo) return;
    const { x, y } = canvasPos(e);
    const d = planeDragRef.current;
    if (!d) { r.setCursorFree(x, y); return; }
    r.setCursorFree(x, y);
    r.fireDrag(x - d.startX, y - d.startY);
  };
  const onCanvasPointerUp = () => {
    const r = radarRef.current;
    const d = planeDragRef.current;
    planeDragRef.current = null;
    if (!r || !d) return;
    r.endFire();
    pollHud();
  };
  const onCanvasWheel = (e: React.WheelEvent<HTMLCanvasElement>) => {
    const r = radarRef.current;
    if (!r || r.demo || phase !== 'radar' || !r.selected()) return;
    const now = performance.now();
    if (now - wheelThrottleRef.current < 130) return;
    wheelThrottleRef.current = now;
    r.altitudeSelected(e.deltaY < 0 ? 500 : -500);
    r.fireSelected();
    pollHud();
  };

  const onReplayFile = (e: React.ChangeEvent<HTMLInputElement>) => {
    const file = e.target.files?.[0];
    e.target.value = '';
    if (!file) return;
    file.text().then((txt) => {
      try {
        const j = JSON.parse(txt) as { airportIdx?: number; skill?: number; seedByte?: number; events?: ReplayEvent[] };
        if (typeof j.airportIdx !== 'number' || j.airportIdx < 0 || j.airportIdx > 4 ||
            typeof j.skill !== 'number' || !Array.isArray(j.events)) throw new Error('bad replay');
        replayFromFileRef.current = true;
        startShift(j.airportIdx, { replaySkill: j.skill, replayEvents: j.events, seedByte: typeof j.seedByte === 'number' ? j.seedByte : undefined });
      } catch { sid.deny(); }
    });
  };

  const click = (fn: () => void) => () => { sid.ensure(); fn(); };

  // offers (6.PRG l500-515): from the career rank while a career is
  // active, otherwise from the level picked for the new career
  const rkBasis = careerActive ? rk : skillDigit;
  const { m1, m2 } = offerRange(rkBasis);
  const offers = [];
  for (let ap1 = m1; ap1 <= m2; ap1++) {
    const sk = offerSkill(rkBasis, ap1) ?? 1;
    offers.push({ ap1, code: RADARS[ap1 - 1].code, name: AIRPORT_NAMES[ap1 - 1], skill: sk });
  }
  void rk;

  const T = (phrase: string) => translate(settings.language, phrase);

  const ev = evalData;
  const evNoErrors = !!ev && ev.crashes + ev.badExits + ev.emergExits + ev.conflictMinInt + ev.delayMinInt === 0;
  const evVerdictText = !ev ? '' : ev.abandoned ? T('Zmiana przerwana — bez rozliczenia') : ev.fired ? T('Zostałeś zwolniony') :
    evNoErrors ? T('Gratulacje — bez błędów') : T('Dobra robota');

  return (
    <div className={`app${phase === 'menu' ? ' ka-inmenu' : ''}${bootReady ? '' : ' ka-booting'}${introUnderlay ? ' ka-underlay' : ''}`} ref={appRef}>
      <LanguageSwitcher language={settings.language} onChange={(l) => updateSettings({ language: l })} />
      <div ref={screenwrapRef} className={`ka-screenwrap${stageReady || introUnderlay ? '' : ' ka-stagehidden'}`}>
        <canvas
          ref={canvasRef}
          className="game-screen"
          style={{ imageRendering: settings.crtAntialiasing ? 'auto' : 'pixelated' }}
          width={960}
          height={600}
          onPointerDown={onCanvasPointerDown}
          onPointerMove={onCanvasPointerMove}
          onPointerUp={onCanvasPointerUp}
          onPointerCancel={onCanvasPointerUp}
          onWheel={onCanvasWheel}
          onContextMenu={(e) => e.preventDefault()}
        />
        {!glOk && fbStyle && (settings.crtEnabled || settings.crtPalette !== 'current') && (
          <div className="ka-crt-fallback" style={fbStyle} aria-hidden="true" />
        )}
      </div>
      <input ref={fileRef} type="file" accept=".json,application/json" style={{ display: 'none' }} onChange={onReplayFile} />
      <div className={`ka-intro-shell${phase === 'title' || introUnderlay ? '' : ' ka-intro-off'}`} onPointerDown={() => {
          sid.ensure();
          if (phase === 'title') exitTitle(); // loco intro: any press exits to menu
          else if (phase === 'menu' && introUnderlayRef.current) skipIntroTransition();
        }}>
          <div className="ka-intro-frame">
            <canvas ref={introCanvasRef} className="ka-intro-canvas" width={320} height={200} aria-hidden="true"
              style={{ filter: introGlOk ? '' : crtFallbackFilter(settings.crtEnabled || settings.crtPalette !== 'current', settings.crtColorMode) }} />
            <canvas ref={introGlCanvasRef} className="ka-crt-gl" style={{ display: 'none' }} aria-hidden="true" />
            {!introGlOk && (settings.crtEnabled || settings.crtPalette !== 'current') && fbStyle && (
              <div className="ka-intro-fallback" style={fbStyle} aria-hidden="true" />
            )}
          </div>
        </div>

      {/* ---------- ONE native web menu panel (React/DOM) ---------- */}
      {/* ---------- Locomotion-style menu (.wwrap/.wcard) ---------- */}
      <div className={`wwrap ${motionOpen ? 'menuMotionOpen' : 'menuMotionClosed'}${motionSwap ? ' menuMotionSwap' : ''}${wallpaperExiting ? ' menuWallpaperExiting' : ''}`}>
        {true && <MenuBoard airportIdx={offerSel - 1} skill={offerSkill(rkBasis, offerSel) ?? 1} seedByte={previewSeed} wallpaperVisible={wallpaperVisible || wallpaperExiting} boardVisible={!boardHidden && phase === 'menu'} active={phase === 'menu' || phase === 'eval' || !!hud?.paused}
          crtEnabled={settings.crtEnabled} crtPalette={settings.crtPalette} crtAntialiasing={settings.crtAntialiasing}
          crtColorMode={settings.crtColorMode} crtRasterWidth={settings.crtRasterWidth} crtIntensity={settings.crtIntensity} />}
        {phase === 'menu' && menuView === 'main' && ( <MainView T={T} click={click} menuDrop={menuDrop} setMenuDrop={setMenuDrop}
              careerActive={careerActive} rk={rk} careerTotal={careerTotal} enterMenu={enterMenu}
              offerSel={offerSel} setOfferSel={setOfferSel} skillDigit={skillDigit} setSkillDigit={setSkillDigit}
              offers={offers} startFromMenu={startFromMenu} startShift={startShift} previewSeed={previewSeed}
              beginIntro={beginIntro} switchMenuView={switchMenuView} menuTransition={menuTransition} fileRef={fileRef} />)}

        {phase === 'menu' && menuView === 'rules' && ( <RulesView T={T} click={click} switchMenuView={switchMenuView} />)}

        {phase === 'menu' && menuView === 'audio' && ( <AudioView T={T} click={click} switchMenuView={switchMenuView} settings={settings} updateSettings={updateSettings} />)}

        {phase === 'menu' && menuView === 'graphics' && ( <GraphicsView T={T} click={click} switchMenuView={switchMenuView} settings={settings} updateSettings={updateSettings}
              isFs={isFs} toggleFullscreen={toggleFullscreen} />)}

        {phase === 'eval' && ev && ( <EvalCard T={T} click={click} ev={ev} evVerdictText={evVerdictText}
              evalSel={evalSel} setEvalSel={setEvalSel} evalActivate={evalActivate} />)}
        {phase === 'radar' && hud?.paused && (
          <div className="wcard">
            <h1>{T('PAUZA')}</h1>
            <button type="button" className="wbtn on-cyan" onClick={click(togglePause)}>{T('WRÓĆ DO GRY')}</button>
          </div>
        )}
      <div className="ka-corner">
        {phase === 'radar' && (hud?.turbo || isReplayRef.current) && (
          <span className="ka-corner-state">
            {hud?.turbo ? T('Turbo') : ''}
            {hud?.turbo && isReplayRef.current ? ' ' : ''}
            {isReplayRef.current ? T('Powtórka') : ''}
          </span>
        )}
        {phase === 'radar' && hud?.demo && (
          <button type="button" className="chip" onClick={click(exitDemo)} title={T('Wyjście z demo')} aria-label={T('Wyjście z demo')}>{'■'}</button>
        )}
        {phase === 'radar' && hud && !hud.demo && (
          <>
            {!isReplayRef.current && (
              <button type="button" className="chip" disabled={hud.paused} onClick={click(restartShift)} title={T('Restart zmiany')} aria-label={T('Restart zmiany')}>{'↻'}</button>
            )}
            <button type="button" className="chip" onClick={click(togglePause)} title={hud.paused ? T('Wznów') : T('Pauza')} aria-label={hud.paused ? T('Wznów') : T('Pauza')}>{hud.paused ? '▶' : '⏸'}</button>
            <button type="button" className="chip" onClick={click(() => endShiftRef.current(false))} title={T('Zakończ zmianę')} aria-label={T('Zakończ zmianę')}>{'■'}</button>
          </>
        )}
        <button type="button" className="chip ka-fs" onClick={click(toggleFullscreen)} title={isFs ? T('Zwykły ekran') : T('Pełny ekran')} aria-label={isFs ? T('Zwykły ekran') : T('Pełny ekran')}><svg width="18" height="18" viewBox="0 0 20 20" aria-hidden="true" focusable="false"><path d={isFs ? "M3.4 2L2 3.4l2.8 2.8L3 8h5V3L6.2 4.8 3.4 2zm11.8 4.2L18 3.4 16.6 2l-2.8 2.8L12 3v5h5l-1.8-1.8zM4.8 13.8L2 16.6 3.4 18l2.8-2.8L8 17v-5H3l1.8 1.8zM17 12h-5v5l1.8-1.8 2.8 2.8 1.4-1.4-2.8-2.8L17 12z" : "M7 2H2v5l1.8-1.8L6.5 8 8 6.5 5.2 3.8 7 2zm6 0l1.8 1.8L12 6.5 13.5 8l2.7-2.7L18 7V2h-5zm.5 10L12 13.5l2.7 2.7L13 18h5v-5l-1.8 1.8-2.7-2.8zm-7 0l-2.7 2.7L2 13v5h5l-1.8-1.8L8 13.5 6.5 12z"} fill="currentColor" /></svg></button>
      </div>
      </div>
    </div>
  );
}
