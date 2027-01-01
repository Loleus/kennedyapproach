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

import { useCallback, useEffect, useLayoutEffect, useMemo, useRef, useState } from 'react';
import { TITLE_PIC, RADARS } from './port/assets';
import { KennedyRadar, SHIFT_LEN_SEC, type ReplayEvent } from './port/sim';
import {
  offerRange, offerSkill, salaryMoOfRk, gsOfRk,
  SKILL_NAMES, AIRPORT_NAMES, type EvalScreenData,
} from './port/menus';
import { renderFrame, W, H, type VicRegs } from './port/vic';
import {
  CrtRenderer, CRT_PRESETS, CRT_COLOR_MODES, CRT_PALETTE_OPTIONS, SID_PROFILE_OPTIONS,
  crtFallbackFilter, crtFallbackBackgrounds,
} from './port/crt';
import { sid } from './audio/sid';
import { platform } from './platform';
import { DEFAULT_SETTINGS, loadSettings, SETTINGS_KEY, type Settings } from './app/settings';
import { savedCareer, saveCareer } from './app/career';
import { LanguageSwitcher } from './components/LanguageSwitcher';
import { ToggleRow } from './components/ToggleRow';
import { MenuBoard } from './menu/MenuBoard';
import { translate } from './i18n';
import './App.css';

type Phase = 'menu' | 'radar' | 'eval' | 'title';
// TITLE intro (locomotion C64IntroPlayer behaviour): only the last
// two screens — the preloaded colour title card, then the live
// TITLE_PIC frame; any click / Esc / Space returns to the menu.
const INTRO_SRC = [`${import.meta.env.BASE_URL}intro/title_v2.png`];
const INTRO_STEP_MS = 3000;
type MenuView = 'main' | 'audio' | 'graphics' | 'rules';


function randomSeedByte(): number {
  return window.crypto?.getRandomValues(new Uint8Array(1))?.[0] ?? Math.floor(Math.random() * 256);
}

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

// shift length on the game clock (T% x 600 s): 10m, 40m, 2h10m, 1h20m, 50m
function fmtShiftLen(sec: number): string {
  const m = Math.round(sec / 60);
  return m >= 60 ? `${Math.floor(m / 60)}h${String(m % 60).padStart(2, '0')}m` : `${m}m`;
}

// Duplicate-rAF-loop guard (module token): if an HMR remount ever
// leaves a second animation loop alive, both loops feed
// KennedyRadar.update() and the game clock runs at 2x.  Each loop
// captures its token and self-terminates when superseded.
let radarLoopToken: object | null = null;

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
  const introImgsRef = useRef<HTMLImageElement[]>([]);
  const introCanvasRef = useRef<HTMLCanvasElement>(null);
  const introGlCanvasRef = useRef<HTMLCanvasElement>(null);
  const introCrtRef = useRef<CrtRenderer | null>(null);
  const introOffRef = useRef<HTMLCanvasElement | null>(null);
  const [introGlOk, setIntroGlOk] = useState(false);
  const introImgDataRef = useRef<ImageData | null>(null);
  const introStepRef = useRef(0);
  const introPromiseRef = useRef<Promise<HTMLImageElement[]> | null>(null);
  const introStartRef = useRef(0);
  // Locomotion menu motion (build 50i240), copied: the card parks
  // off-right, the MenuBoard wallpaper parks off-left. openMenuMotion
  // (= loco je) opens both after a double-rAF; menuTransition (= loco B)
  // closes them — card right, wallpaper left — and fires the action
  // after Pc=500ms (closeWallpaper) or Fc=480ms (swap).
  const MENU_PC = 500, MENU_FC = 480;
  const [motionOpen, setMotionOpen] = useState(false);
  const [motionSwap, setMotionSwap] = useState(false);
  const [wallpaperVisible, setWallpaperVisible] = useState(false);
  const [wallpaperExiting, setWallpaperExiting] = useState(false);
  // stage gate (loco waits for the render): the canvas stack stays
  // hidden until the loop has presented the first frame of radar/title
  const [stageReady, setStageReady] = useState(false);
  const stageReadyRef = useRef(false);
  const setStageGate = useCallback((v: boolean) => { stageReadyRef.current = v; setStageReady(v); }, []);
  const motionSwapRef = useRef(false);
  const motionRaf1 = useRef<number | null>(null);
  const motionRaf2 = useRef<number | null>(null);
  const motionTimer = useRef<number | null>(null);
  const swapTimer = useRef<number | null>(null);
  const menuBusyRef = useRef(false);
  // Around TITLE the prerendered game board must never show (loco:
  // boardVisible=false while the destination sits in the underlay)
  const [boardHidden, setBoardHidden] = useState(false);
  const boardTimer = useRef<number | null>(null);
  const [introUnderlay, setIntroUnderlay] = useState(false);
  const [introStep, setIntroStep] = useState(0);
  // One random $FB byte per menu visit, shared by the MenuBoard
  // preview and the START that follows from it: with the preview
  // pinned to seed 0xFF and START drawing a fresh byte, the revealed
  // preview board and the first game frame showed different planes
  const [previewSeed, setPreviewSeed] = useState(() => randomSeedByte());
  const introUnderlayRef = useRef(false);
  const introUnderlayModeRef = useRef<'img' | 'frame'>('img');
  useEffect(() => { introUnderlayRef.current = introUnderlay; }, [introUnderlay]);
  const exitTitle = useCallback(() => {
    const step = Math.floor((performance.now() - introStartRef.current) / INTRO_STEP_MS);
    introUnderlayModeRef.current = step < INTRO_SRC.length ? 'img' : 'frame';
    introUnderlayRef.current = true;
    setIntroUnderlay(true);
    if (boardTimer.current !== null) window.clearTimeout(boardTimer.current);
    boardTimer.current = window.setTimeout(() => {
      boardTimer.current = null;
      setIntroUnderlay(false);
      introUnderlayRef.current = false;
    }, MENU_PC + 100);
    setPhase('menu');
  }, []);
  const cancelMotionRafs = useCallback(() => {
    if (motionRaf1.current !== null) { cancelAnimationFrame(motionRaf1.current); motionRaf1.current = null; }
    if (motionRaf2.current !== null) { cancelAnimationFrame(motionRaf2.current); motionRaf2.current = null; }
  }, []);
  const setSwap = useCallback((v: boolean) => { motionSwapRef.current = v; setMotionSwap(v); }, []);
  const openMenuMotion = useCallback((openWallpaper: boolean) => { // loco je()
    cancelMotionRafs();
    motionRaf1.current = requestAnimationFrame(() => {
      motionRaf1.current = null;
      motionRaf2.current = requestAnimationFrame(() => {
        motionRaf2.current = null;
        setMotionOpen(true);
        if (openWallpaper) setWallpaperVisible(true);
        if (motionSwapRef.current) {
          if (swapTimer.current !== null) window.clearTimeout(swapTimer.current);
          swapTimer.current = window.setTimeout(() => { swapTimer.current = null; setSwap(false); }, MENU_FC);
        }
      });
    });
  }, [cancelMotionRafs, setSwap]);
  const menuTransition = useCallback((action: () => void, opts: { swap?: boolean; closeWallpaper?: boolean; revealBoard?: boolean } = {}) => { // loco B() (no busy guard: a repeat call replaces the pending timer, as in loco)
    menuBusyRef.current = true;
    cancelMotionRafs();
    setMotionOpen(false);
    if (opts.swap) setSwap(true);
    if (opts.closeWallpaper) {
      setWallpaperVisible(false); setWallpaperExiting(true);
      if (opts.revealBoard) {
        setBoardHidden(false);
        if (boardTimer.current !== null) { window.clearTimeout(boardTimer.current); boardTimer.current = null; }
        setIntroUnderlay(false);
        introUnderlayRef.current = false;
      }
    }
    if (motionTimer.current !== null) window.clearTimeout(motionTimer.current);
    motionTimer.current = window.setTimeout(() => {
      motionTimer.current = null;
      menuBusyRef.current = false;
      if (opts.closeWallpaper) setWallpaperExiting(false);
      action();
      if (opts.swap) openMenuMotion(false);
    }, opts.swap ? MENU_FC : MENU_PC);
  }, [setSwap, openMenuMotion, cancelMotionRafs]);
  // first load: the boot gate (below) holds the wrap hidden until the
  // preload finishes, then je() slides menu+wallpaper in — as in loco,
  // EVERY entry slides in, the first one included (just not before
  // the preload is done)
  // loco screen-change effect: entering 'game' resets every motion flag;
  // returning to the menu re-opens (wallpaper slides back in from the left)
  const prevPhaseRef = useRef(phase);
  useEffect(() => {
    const prev = prevPhaseRef.current;
    if (prev === phase) return;
    prevPhaseRef.current = phase;
    if (phase === 'eval') { openMenuMotion(true); return; }
    if (phase !== 'menu') {
      cancelMotionRafs();
      setMotionOpen(false); setSwap(false); setWallpaperVisible(false); setWallpaperExiting(false);
      if (motionTimer.current !== null) { window.clearTimeout(motionTimer.current); motionTimer.current = null; }
      menuBusyRef.current = false;
      if (swapTimer.current !== null) { window.clearTimeout(swapTimer.current); swapTimer.current = null; }
      if (phase === 'radar') {
        setIntroUnderlay(false); introUnderlayRef.current = false; setBoardHidden(false);
        if (boardTimer.current !== null) { window.clearTimeout(boardTimer.current); boardTimer.current = null; }
      }
      return;
    }
    if (prev === 'title') {
      // intro stays rendered beneath the entering menu (loco underlay)
      // until the wallpaper has fully covered it — the picture that was
      // on screen at the press (forcing the last/live frame here made
      // the first title screen jump to the second on exit)
      const exitStep = Math.floor((performance.now() - introStartRef.current) / INTRO_STEP_MS);
      introUnderlayModeRef.current = exitStep < INTRO_SRC.length ? 'img' : 'frame';
      setIntroUnderlay(true);
      introUnderlayRef.current = true;
      if (boardTimer.current !== null) window.clearTimeout(boardTimer.current);
      boardTimer.current = window.setTimeout(() => {
        boardTimer.current = null;
        setIntroUnderlay(false);
        introUnderlayRef.current = false;
      }, MENU_PC + 100);
    } else if (prev !== 'menu') {
      setBoardHidden(false);
    }
    if (prev !== 'menu') setPreviewSeed(randomSeedByte());
    openMenuMotion(prev !== 'menu');
  }, [phase, openMenuMotion, cancelMotionRafs, setSwap]);
  useEffect(() => {
    document.documentElement.dataset.screen = phase === 'radar' ? 'game' : phase;
    window.dispatchEvent(new Event('kennedyapproach:screen'));
    if (phase === 'radar') platform.gameplayStart();
    else platform.gameplayStop();
  }, [phase]);
  useEffect(() => () => { // loco mount cleanup
    cancelMotionRafs();
    if (motionTimer.current !== null) window.clearTimeout(motionTimer.current);
    if (swapTimer.current !== null) window.clearTimeout(swapTimer.current);
  }, [cancelMotionRafs]);
  const switchMenuView = useCallback((v: MenuView) => { // loco B(..., {swap:true})
    menuTransition(() => setMenuView(v), { swap: true });
  }, [menuTransition]);
  // Preload starts at the TITLE click (parallel to the 500ms menu
  // exit), so at the phase switch the first frame renders instantly —
  // no exposed MenuBoard gap while images decode (loco preloads its
  // intro phases before mounting the player).
  const preloadIntro = useCallback(() => {
    if (!introPromiseRef.current) {
      introPromiseRef.current = Promise.all(INTRO_SRC.map((src) => {
        const im = new Image();
        im.src = src;
        return im.decode().then(() => im).catch(() => im);
      }));
    }
    return introPromiseRef.current;
  }, []);
  const startIntro = () => {
    void preloadIntro().then((imgs) => {
      introImgsRef.current = imgs;
      introStartRef.current = performance.now();
      introStepRef.current = 0;
      setIntroStep(0);
      setIntroUnderlay(false);
      introUnderlayRef.current = false;
      setPhase('title');
    });
  };
  // Press during the TITLE exit (underlay already rendered): finish
  // the transition immediately instead of ignoring the input
  const skipIntroTransition = useCallback(() => {
    if (!introUnderlayRef.current) return;
    if (motionTimer.current !== null) { window.clearTimeout(motionTimer.current); motionTimer.current = null; }
    menuBusyRef.current = false;
    setWallpaperExiting(false);
    startIntro();
  }, []);
  // Full boot preload (loco: everything waits for app-ready): intro
  // assets + fonts decoded while the wrap is hidden, then the gate
  // lifts and je() slides menu + wallpaper in — always, also first time.
  const [bootReady, setBootReady] = useState(false);
  // Locomotion loader: the black #boot cover (index.html) stays up while
  // the credit shows and every asset group preloads (progress bar);
  // reveal only when all groups are done AND the credit has been up for
  // 400 ms — then the menu slides in as before. Failsafe: 6 s.
  useEffect(() => {
    let live = true;
    let introPct = 0, fontPct = 0, logoPct = 0;
    let revealed = false, creditShown = false, creditShownAt = 0, revealTimer = 0;
    const hideBootDom = () => {
      const b = document.getElementById('boot');
      if (b) b.style.display = 'none';
      const sp = document.getElementById('loading-spinner');
      if (sp) sp.style.display = 'none';
      const lb = document.getElementById('loadbar');
      if (lb) lb.style.display = 'none';
    };
    const reveal = () => {
      revealed = true;
      platform.loadingFinished();
      requestAnimationFrame(() => {
        hideBootDom();
        if (live) { setBootReady(true); openMenuMotion(true); }
      });
    };
    const applyBootPct = () => {
      const pct = (introPct + fontPct + logoPct) / 3;
      const bar = document.getElementById('loadbar-fill');
      if (bar) bar.style.width = `${Math.round(pct * 100)}%`;
      if (pct >= 1 && creditShown && !revealed && live) {
        const hold = Math.max(0, 400 - (performance.now() - creditShownAt));
        if (hold > 0) {
          if (!revealTimer) revealTimer = window.setTimeout(() => { revealTimer = 0; applyBootPct(); }, hold);
          return;
        }
        reveal();
      }
    };
    const startPreloads = () => {
      void preloadIntro().then((imgs) => {
        introImgsRef.current = imgs;
        introPct = 1; applyBootPct();
      }, () => { introPct = 1; applyBootPct(); });
      const fontLoads = [
        document.fonts.load('16px "Chelsea Market"', 'Aa'),
        document.fonts.load('16px "Chelsea Market"', 'ąćęłńóśźż'),
        document.fonts.load('1em "Yarin"', '©2026 LUKAMI'),
      ];
      let done = 0;
      for (const p of fontLoads) {
        const bump = () => { done++; fontPct = done / fontLoads.length; applyBootPct(); };
        p.then(bump, bump);
      }
      const logo = new Image();
      logo.onload = logo.onerror = () => { logoPct = 1; applyBootPct(); };
      logo.src = `${import.meta.env.BASE_URL}logo-wordmark.png`;
    };
    const onLoaderCreditShown = () => {
      if (creditShown) return;
      creditShown = true;
      creditShownAt = performance.now();
      startPreloads();
      applyBootPct();
    };
    window.addEventListener('lukami-shown', onLoaderCreditShown, { once: true });
    if (document.documentElement.dataset.lukamiShown === '1') onLoaderCreditShown();
    const failsafe = window.setTimeout(() => {
      if (!revealed && live) reveal();
    }, 6000);
    return () => {
      live = false;
      window.removeEventListener('lukami-shown', onLoaderCreditShown);
      if (revealTimer) window.clearTimeout(revealTimer);
      window.clearTimeout(failsafe);
    };
  }, [preloadIntro, openMenuMotion]);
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

  useLayoutEffect(() => {
    const gl = introGlCanvasRef.current;
    if (gl && !introCrtRef.current) {
      introCrtRef.current = new CrtRenderer(gl);
      setIntroGlOk(introCrtRef.current.available);
    }
  }, []);

  // TITLE picture (loco C64IntroPlayer): ONE dedicated canvas, painted
  // in layout effect when the step/mode/CRT settings change — the
  // colour card PNG, then the live TITLE_PIC frame. Never the game
  // canvas stack (no second GL canvas, no game showing around TITLE).
  useLayoutEffect(() => {
    if (phase !== 'title' && !introUnderlay) return;
    const c = introCanvasRef.current;
    const ctx = c?.getContext('2d');
    if (!c || !ctx) return;
    if (!introOffRef.current) {
      const off = document.createElement('canvas'); off.width = W; off.height = H;
      introOffRef.current = off;
    }
    const off = introOffRef.current;
    const octx = off.getContext('2d');
    if (!octx) return;
    ctx.imageSmoothingEnabled = false;
    octx.imageSmoothingEnabled = false;
    const useImg = phase === 'title' ? introStep < INTRO_SRC.length : introUnderlayModeRef.current === 'img';
    const im = useImg ? introImgsRef.current[0] : undefined;
    if (im && im.complete && im.naturalWidth) {
      octx.fillStyle = '#000'; octx.fillRect(0, 0, W, H);
      octx.drawImage(im, 0, 0, W, H);
    } else {
      if (!introImgDataRef.current) introImgDataRef.current = octx.createImageData(W, H);
      renderFrame(titleFrame.mem, titleFrame.color, titleFrame.regs, [], introImgDataRef.current.data);
      octx.putImageData(introImgDataRef.current, 0, 0);
    }
    ctx.drawImage(off, 0, 0);
    // identical CRT pass as the game stage (loco retargets its one
    // overlay between menu/game/intro canvases — same effect everywhere)
    const st = settings;
    const crt = introCrtRef.current;
    const glCanvas = introGlCanvasRef.current;
    const master = st.crtEnabled || st.crtPalette !== 'current';
    const crtActive = st.crtEnabled && (st.crtIntensity > 0.005 || st.crtColorMode !== 'color');
    const paletteActive = st.crtPalette !== 'current' && st.crtColorMode === 'color';
    if (crt && glCanvas && crt.available && master && (crtActive || paletteActive)) {
      glCanvas.style.display = 'block';
      glCanvas.style.imageRendering = st.crtAntialiasing ? 'auto' : 'pixelated';
      crt.draw(off, {
        enabled: st.crtEnabled || st.crtPalette !== 'current',
        effectsEnabled: st.crtEnabled,
        antialiasing: st.crtAntialiasing,
        colorMode: st.crtColorMode,
        palette: st.crtPalette,
        rasterWidth: st.crtRasterWidth,
        intensity: st.crtIntensity,
        c64PixelSize: Math.max(2, (c.clientWidth || 960) / 320),
      });
    } else if (glCanvas) {
      glCanvas.style.display = 'none';
    }
  }, [phase, introUnderlay, introStep, titleFrame, settings]);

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

  // ---- keyboard shortcuts mirroring the native menu buttons ----
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      sid.ensure();
      // browser/OS chords pass through untouched (Ctrl+Shift+R hard
      // reload, Ctrl+D bookmark, ...): the plain-letter shortcuts
      // below match on e.code, which ignores modifiers, so
      // Ctrl+Shift+R used to open the replay file picker instead
      if (e.ctrlKey || e.metaKey || e.altKey) return;
      if (e.code === 'KeyM') { toggleMute(); return; }
      const ph = phaseRef.current;
      if (ph === 'title') {
        if (e.code === 'Escape' || e.code === 'Space') { e.preventDefault(); exitTitle(); }
        return;
      }
      if (ph === 'menu') {
        if (introUnderlayRef.current && (e.code === 'Escape' || e.code === 'Space')) { e.preventDefault(); skipIntroTransition(); return; }
        if (menuView !== 'main') {
          if (e.code === 'Escape' || e.code === 'Backspace') {
            e.preventDefault();
            switchMenuView('main');
            sid.move();
          }
          return;
        }
        const { m1, m2 } = offerRange(careerActiveRef.current ? rkRef.current : skillDigit);
        if (e.code.startsWith('Digit')) {
          const d = parseInt(e.code.slice(5), 10);
          if (!careerActiveRef.current && d >= 1 && d <= 5) { setSkillDigit(d); setOfferSel((v) => Math.max(offerRange(d).m1, Math.min(offerRange(d).m2, v))); sid.move(); }
          return;
        }
        switch (e.code) {
          case 'ArrowUp':
            e.preventDefault(); setOfferSel((v) => Math.max(m1, v - 1)); sid.move(); break;
          case 'ArrowDown':
            e.preventDefault(); setOfferSel((v) => Math.min(m2, v + 1)); sid.move(); break;
          case 'ArrowLeft': case 'KeyA':
            e.preventDefault(); setSkillDigit((v) => Math.max(1, Math.min(5, v - 1))); sid.move(); break;
          case 'ArrowRight': case 'KeyC':
            e.preventDefault(); setSkillDigit((v) => Math.max(1, Math.min(5, v + 1))); sid.move(); break;
          case 'Enter': e.preventDefault(); startFromMenu(offerSel); break;
          case 'KeyD': startShift(0, { demo: true }); break;
          case 'KeyR': fileRef.current?.click(); break;
        }
        return;
      }
      if (ph === 'eval') {
        const max = evalData?.continueCareer ? 4 : 3;
        if (e.code.startsWith('Digit')) {
          const d = parseInt(e.code.slice(5), 10);
          if (d >= 1 && d <= max) { setEvalSel(d); evalActivate(d); }
          else sid.deny();
          return;
        }
        switch (e.code) {
          case 'ArrowUp': case 'KeyW':
            e.preventDefault(); setEvalSel((v) => Math.max(1, v - 1)); sid.move(); break;
          case 'ArrowDown': case 'KeyS':
            e.preventDefault(); setEvalSel((v) => Math.min(max, v + 1)); sid.move(); break;
          case 'Enter': e.preventDefault(); evalActivate(evalSel); break;
        }
        return;
      }
      // radar phase
      const r = radarRef.current;
      if (!r) return;
      if (r.demo) { exitDemoRef.current(); return; } // any key ends the demo film
      const JOY = ['ArrowLeft', 'ArrowRight', 'ArrowUp', 'ArrowDown', 'KeyA', 'KeyD', 'KeyW', 'KeyS', 'Space', 'Tab', 'Enter', 'Backspace', 'KeyH', 'F1'];
      if (e.code === 'Escape') { endShiftRef.current(false); return; }
      if (!JOY.includes(e.code)) return;
      e.preventDefault();
      if (e.code === 'F1') { r.paused = !r.paused; pollHud(); return; }
      if (e.code === 'Tab') { if (!e.repeat) { r.cycleSelection(e.shiftKey ? -1 : 1); r.cursorToSelection(); } pollHud(); return; }
      if (!r.selected()) r.cycleSelection(1);
      switch (e.code) {
        // held sideways key = stick deflection: SVAR$18-equivalent
        // accumulation; at the threshold the HOLD transmits and the
        // plain turn of that repeat is skipped (original: the hold
        // is a consequence of the deflection, not of a button)
        case 'ArrowLeft': case 'KeyA': if (!r.keyHoldAccum(-1) && !e.repeat) r.turnSelected(-45); break;
        case 'ArrowRight': case 'KeyD': if (!r.keyHoldAccum(1) && !e.repeat) r.turnSelected(45); break;
        case 'ArrowUp': case 'KeyW': r.altitudeSelected(500); break;
        case 'ArrowDown': case 'KeyS': r.altitudeSelected(-500); break;
        case 'Space': r.turbo = true; break; // turbo hold ONLY: no fire, no synthesis (user report: it talked to the last selected aircraft at every turbo press)
        case 'Enter': if (!e.repeat) r.landSelected(); break;
        case 'KeyH': if (!e.repeat) r.holdSelected(); break;
        case 'Backspace': if (!e.repeat) r.exitSelected(); break;
      }
      // no speech while deflected: fx pips on step changes only;
      // the readback speaks on key release (onKeyUp).
      pollHud();
    };
    const onKeyUp = (e: KeyboardEvent) => {
      if (e.code === 'Space' && radarRef.current) radarRef.current.turbo = false;
      // stick centre (W $2B59): release transmits phrase 25 + readback
      if (['ArrowLeft', 'ArrowRight', 'ArrowUp', 'ArrowDown', 'KeyA', 'KeyD', 'KeyW', 'KeyS'].includes(e.code)) radarRef.current?.keyReleaseTransmit();
      if (['ArrowLeft', 'ArrowRight', 'ArrowUp', 'ArrowDown', 'Space', 'Tab'].includes(e.code)) e.preventDefault();
    };
    const onBlur = () => { if (radarRef.current) radarRef.current.turbo = false; };
    window.addEventListener('keydown', onKey);
    window.addEventListener('keyup', onKeyUp);
    window.addEventListener('blur', onBlur);
    document.addEventListener('visibilitychange', onBlur);
    return () => {
      window.removeEventListener('keydown', onKey);
      window.removeEventListener('keyup', onKeyUp);
      window.removeEventListener('blur', onBlur);
      document.removeEventListener('visibilitychange', onBlur);
    };
  }, [evalActivate, evalData, evalSel, menuView, offerSel, pollHud, skillDigit, startFromMenu, startShift, toggleMute, exitTitle]);

  // ---- render loop: PAL 50 Hz fixed-step sim + VIC frame ----
  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    // CRT raster pass: separate WebGL overlay canvas above the 2D
    // source canvas, exactly like loco's WozzleCrtOverlay
    const glCanvas = document.createElement('canvas');
    glCanvas.className = 'ka-crt-gl';
    glCanvas.style.display = 'none';
    glCanvas.setAttribute('aria-hidden', 'true');
    canvas.parentElement?.appendChild(glCanvas);
    const crt = new CrtRenderer(glCanvas);
    crtRef.current = crt;
    glCanvasRef.current = glCanvas;
    setGlOk(crt.available);
    if (!offRef.current) {
      const off = document.createElement('canvas');
      off.width = W; off.height = H;
      offRef.current = off;
      imgRef.current = off.getContext('2d')!.createImageData(W, H);
    }
    const offCtx = offRef.current.getContext('2d')!;
    const img = imgRef.current!;
    let raf = 0;
    let loopErrShown = false;
    let last = performance.now();
    let palAcc = 0;
    let staticKey: string | null = null; // last painted static (title/underlay) frame
    const token = {};
    radarLoopToken = token;
    const loop = (t: number) => {
      if (radarLoopToken !== token) return; // superseded loop: stop
      const dt = Math.min(0.05, (t - last) / 1000);
      last = t;
      const r = radarRef.current;
      let paint = false; // present this frame (hidden phases paint nothing)
      const crtSig = () => {
        const st = settingsRef.current;
        return `${st.crtEnabled}|${st.crtPalette}|${st.crtAntialiasing}|${st.crtColorMode}|${st.crtRasterWidth}|${st.crtIntensity}|${canvas.clientWidth}`;
      };
      try {
        if (phaseRef.current === 'title') {
          // timing only: the intro canvas paints in its layout effect
          const step = Math.floor((performance.now() - introStartRef.current) / INTRO_STEP_MS);
          if (step > INTRO_SRC.length) {
            exitTitle(); // last intro picture stays under the entering menu (underlay shell)
          } else if (step !== introStepRef.current) {
            introStepRef.current = step;
            setIntroStep(step);
          }
        } else if (phaseRef.current === 'radar' && r) {
          if (!r.paused) {
            palAcc += dt;
            let n = 0;
            while (palAcc >= 0.02 && n < 4) {
              if (r.replayEvents) r.applyDueReplay();
              r.update(0.02);
              palAcc -= 0.02; n++;
            }
            if (palAcc >= 0.02) palAcc = 0;
          }
          if (r.clockSec >= r.shiftEndSec) {
            if (r.demo) exitDemoRef.current();
            else endShiftRef.current();
          }
          if (r.paused) {
            // frozen frame under the pause curtain: present once per
            // settings/size change, not 60x/s (CPU burn)
            const key = `paused|${crtSig()}`;
            if (key !== staticKey) {
              staticKey = key;
              r.prepareFrame();
              renderFrame(r.work, r.color, r.regs, r.sprites(), img.data);
              paint = true;
            }
          } else {
            staticKey = null;
            r.prepareFrame();
            renderFrame(r.work, r.color, r.regs, r.sprites(), img.data);
            paint = true;
          }
        } else if (phaseRef.current === 'eval') {
          // frozen last game frame under the sliding curtain: paint nothing
        } else {
          // menu without underlay: the canvas stack is display:none.
          // VIC-rendering + CRT-presenting it every rAF was pure CPU
          // burn, and that stale title picture flashed at transitions.
        }
      } catch (err) {
        if (!loopErrShown) { loopErrShown = true; console.error('render loop error (loop kept alive):', err); }
      }
      if (paint) {
        offCtx.putImageData(img, 0, 0);
        presentFrame();
      }
      if ((phaseRef.current === 'radar' || phaseRef.current === 'title') && !stageReadyRef.current) {
        screenwrapRef.current?.classList.remove('ka-stagehidden');
        setStageGate(true);
      }
      raf = requestAnimationFrame(loop);
    };
    raf = requestAnimationFrame(loop);
    return () => { if (radarLoopToken === token) radarLoopToken = null; cancelAnimationFrame(raf); crtRef.current = null; glCanvasRef.current = null; glCanvas.remove(); };
  }, [titleFrame, presentFrame]);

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

  const pickSkill = (d: number) => {
    setSkillDigit(d);
    const { m1, m2 } = offerRange(d);
    setOfferSel((v) => Math.max(m1, Math.min(m2, v)));
    sid.move();
  };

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
        {phase === 'menu' && menuView === 'main' && (
          <div className={`wcard${menuDrop ? ' drop-open' : ''}`}>
            <div className="ka-logowrap">
              <div className="ka-logocrop">
                <img className="ka-logo" src={`${import.meta.env.BASE_URL}logo-wordmark.png`} alt="Kennedy Approach" />
              </div>
            </div>
            {careerActive && (
              <div className="wrow ka-career">
                <span>{T('Kariera')} · {T('Ranga')} {Math.min(rk, 5)} · ${careerTotal.toLocaleString()}</span>
                <button type="button" className="wbtn" onClick={click(() => enterMenu('new'))}>{T('Nowa gra')}</button>
              </div>
            )}

            <div className="wrow ka-pickrow">
              <div className="ka-pick">
                <div className="wgroupTitle">{T('Poziom')}</div>
                <div className="wsel menuSel">
                  <button type="button" disabled={careerActive} aria-haspopup="listbox" aria-expanded={menuDrop === 'level'} className={`wselBtn ${menuDrop === 'level' ? 'open' : ''}`}
                    onClick={click(() => setMenuDrop(menuDrop === 'level' ? null : 'level'))}>
                    <span>{SKILL_NAMES[skillDigit - 1]}</span>
                    <span aria-hidden="true">{menuDrop === 'level' ? '▲' : '▼'}</span>
                  </button>
                  {menuDrop === 'level' && (
                    <div className="wlist" role="listbox" aria-label={T('Poziom')}>
                      {[1, 2, 3, 4, 5].map((n) => (
                        <button
                          key={n}
                          type="button"
                          role="option"
                          aria-selected={skillDigit === n}
                          ref={(el) => { if (el && skillDigit === n) { const lst = el.closest('.wlist') as HTMLElement | null; if (lst) lst.scrollTop = Math.max(0, el.offsetTop - 8); } }}
                          className={`wopt ${skillDigit === n ? 'sel' : ''}`}
                          onMouseEnter={() => { setSkillDigit(n); const r = offerRange(n); setOfferSel((v) => Math.max(r.m1, Math.min(r.m2, v))); }}
                          onClick={click(() => { pickSkill(n); setMenuDrop(null); })}
                        >
                          <span className="ka-name">{SKILL_NAMES[n - 1]}</span>
                          <span className="ka-meta">{fmtShiftLen(SHIFT_LEN_SEC[n - 1])}</span>
                        </button>
                      ))}
                    </div>
                  )}
                </div>
              </div>
              <div className="ka-pick">
                <div className="wgroupTitle">{T('Lotnisko')}</div>
                <div className="wsel menuSel">
                  <button type="button" aria-haspopup="listbox" aria-expanded={menuDrop === 'airport'} className={`wselBtn ${menuDrop === 'airport' ? 'open' : ''}`}
                    onClick={click(() => setMenuDrop(menuDrop === 'airport' ? null : 'airport'))}>
                    <span>{offers.find((o) => o.ap1 === offerSel)?.name ?? ''}</span>
                    <span aria-hidden="true">{menuDrop === 'airport' ? '▲' : '▼'}</span>
                  </button>
                  {menuDrop === 'airport' && (
                    <div className="wlist" role="listbox" aria-label={T('Lotnisko')}>
                      {offers.map((o) => (
                        <button
                          key={o.ap1}
                          type="button"
                          role="option"
                          aria-selected={offerSel === o.ap1}
                          ref={(el) => { if (el && offerSel === o.ap1) { const lst = el.closest('.wlist') as HTMLElement | null; if (lst) lst.scrollTop = Math.max(0, el.offsetTop - 8); } }}
                          className={`wopt ${offerSel === o.ap1 ? 'sel' : ''}`}
                          onMouseEnter={() => setOfferSel(o.ap1)}
                          onClick={click(() => { setOfferSel(o.ap1); setMenuDrop(null); })}
                        >
                          <span className="ka-name">{o.name}</span>
                          <span className="ka-meta">{SKILL_NAMES[o.skill - 1]} &middot; {fmtShiftLen(SHIFT_LEN_SEC[o.skill - 1])}</span>
                        </button>
                      ))}
                    </div>
                  )}
                </div>
              </div>
            </div>

            <div className="wrow ka-btnrow">
              <button type="button" className="wbtn" onClick={click(() => { setMenuDrop(null); switchMenuView('graphics'); })}>{T('GRAFIKA')}</button>
              <button type="button" className="wbtn" onClick={click(() => { setMenuDrop(null); switchMenuView('rules'); })}>{T('ZASADY')}</button>
              <button type="button" className="wbtn" onClick={click(() => { setMenuDrop(null); switchMenuView('audio'); })}>{T('DŹWIĘK')}</button>
            </div>

            <div className="wrow ka-btnrow">
              <button type="button" className="wbtn" onClick={click(() => menuTransition(() => startShift(0, { demo: true, seedByte: offerSel === 1 ? previewSeed : undefined }), { closeWallpaper: true, revealBoard: true }))}>{T('DEMO')}</button>
              <button type="button" className="wbtn" onClick={click(() => fileRef.current?.click())}>{T('Wczytaj')}</button>
              <button type="button" className="wbtn" onClick={click(() => {
              if (menuBusyRef.current) return;
              const begin = (imgs: HTMLImageElement[]) => {
                introImgsRef.current = imgs;
                if (boardTimer.current !== null) { window.clearTimeout(boardTimer.current); boardTimer.current = null; }
                introUnderlayModeRef.current = 'img';
                setBoardHidden(true);
                setIntroUnderlay(true);
                introUnderlayRef.current = true;
                menuTransition(() => startIntro(), { closeWallpaper: true });
              };
              if (introImgsRef.current.length) begin(introImgsRef.current);
              else void preloadIntro().then(begin);
            })}>{T('INTRO')}</button>
            </div>

            <div className="wrow">
              <button type="button" className="wbtn on-cyan ka-start" onClick={click(() => startFromMenu(offerSel))}>{T('START')}</button>
            </div>
          </div>
        )}

        {phase === 'menu' && menuView === 'rules' && (
          <div className="wcard">
            <div className="whead">
              <h1 style={{ flex: 1 }}>{T('ZASADY')}</h1>
              <div className="wheadBtns">
                <button type="button" className="wbtn small" onClick={click(() => switchMenuView('main'))}>{T('Wstecz')}</button>
              </div>
            </div>
            <div className="ka-rules">
              <p className="wnote">{T('CEL: sprowadzaj samoloty na lądowanie i wypuszczaj odloty poza ekran. Obsłużone loty dają punkty; kolizje, złe wyjścia i długie konflikty je zabierają.')}</p>
              <p className="wnote">{T('STEROWANIE: przytrzymaj mysz i przeciągnij, aby ustawić kurs i wysokość; zwolnienie wysyła rozkaz (słychać potwierdzenie). Klawisze: A/D lub strzałki — kurs, W/S — wysokość co 500 ft, Spacja — transmituj, Enter — kontakt, H — oczekiwanie w powietrzu, Backspace — wypuść poza ekran, Tab — następny samolot, F1 — pauza, Esc — koniec zmiany.')}</p>
              <p className="wnote">{T('RUCH: skręt wynosi 45° na krok, a wznoszenie i opadanie 1000 ft na krok; samolot stopniowo dochodzi do rozkazanej wysokości i kursu.')}</p>
              <p className="wnote">{T('KONFLIKT: dwa samoloty w powietrzu są w konflikcie, gdy różnica ich pozycji nie przekracza 46 px w poziomie i 23 px w pionie oraz różnica wysokości nie przekracza 937 ft. Praktycznie: trzymaj co najmniej 1000 ft różnicy wysokości albo dystans co najmniej ok. 3 mil (24 kroki jeden za drugim pod 45°). Czas konfliktu liczy się do wyniku (CF); dokładne pokrycie pozycji drugiego samolotu oznacza zderzenie (CR).')}</p>
              <p className="wnote">{T('TEREN: nad górami (DEN) utrzymuj co najmniej 4000 ft — niżej następuje katastrofa. Pasmo górskie ciągnie się wzdłuż zachodniej krawędzi planszy DEN na niemal całą jej wysokość, więc poniżej 4000 ft nie wlatuj w ten pas w ogóle. Burze omijaj poniżej 5000 ft: kontakt z chmurą burzową poniżej 5000 ft to katastrofa, na 5000 ft przelot jest bezpieczny. Nad strefą zakazaną w Waszyngtonie (Kapitol, Biały Dom) nie wolno przelatywać poniżej 5000 ft — tam zestrzelenie oznacza katastrofę (CR). Rzeki i zabudowa na mapie to sceneria — nie mają własnego pułapu.')}</p>
              <p className="wnote">{T('BURZE: na części zmian przez planszę przesuwa się powoli na wschód pas burzowy w postaci dwóch chmur jedna nad drugą (na DCA pomarańczowych, na pozostałych lotniskach żółtych). Strefa niebezpieczna ma ok. 36×34 px. Wlot w burzę poniżej 5000 ft to katastrofa (CR); na 5000 ft i powyżej przelot jest bezpieczny — ruch wchodzący na 5000 ft przechodzi nad nią bez szkody. Burza po przejściu przez planszę znika; na kolejnych zmianach może się w ogóle nie pojawić. Omijaj ją albo przeleć nad nią na 5000 ft.')}</p>
              <p className="wnote">{T('STREFA ZAKAZANA (tylko DCA): nad Białym Domem i Kapitolem — obszar zabudowy na wschód od pasa WSH, za zakrętem rzeki (ok. x226-254, y113-127) — obowiązuje całkowity zakaz lotów poniżej 5000 ft; przelot nad nią poniżej 5000 ft w grze oznacza zestrzelenie, czyli katastrofę (CR). Na 5000 ft (wysokość wejścia ruchu) przelot jest bezpieczny. Tuż obok wolno latać normalnie, zakaz dotyczy tylko samego obszaru zabudowy.')}</p>
              <p className="wnote">{T('KORYTARZE: kropkowane linie to preferowane trasy przylotów i odlotów, nie obowiązkowe pasy ruchu — każdemu samolotowi wolno lecieć dowolną trasą, którą nadasz, także obok korytarza. Jedyne ograniczenia: wylot ze strefy przez właściwy fix na 4000 ft, separacja od innych maszyn, pułapy terenu (DEN), strefa zakazana (DCA), burze i paliwo. Lot obok korytarza, niżej lub wyżej niż sąsiedzi, nie jest sam w sobie karany.')}</p>
              <p className="wnote">{T('LĄDOWANIE: samolot lecący na to lotnisko musi zejść do 0 ft dokładnie nad pasem, ustawiony na kurs pasa (np. ATL: 270). Po przyziemieniu toczy się prosto do końca pasa. Kropki wzdłuż pasa to tylko jego oznaczenie — nie ma osobnego pułapu progowego. Po komendzie CLEAR (Enter) albo rozkazie zejścia do 0 ft samolot jest już na podejściu: nie da się go ponownie wznieść — zostaje tylko skręt, aż do przyziemienia.')}</p>
              <p className="wnote">{T('START: zatwierdzony rozkaz wysokości powyżej 0 rusza samolot z miejsca postoju wzdłuż pasa; oderwanie następuje na 125 ft zawsze prosto przed siebie. Rozkaz kursu wydany na ziemi wykona się dopiero w powietrzu, za lotniskiem.')}</p>
              <p className="wnote">{T('OPÓŹNIENIA: każdy lot ma budżet 160 wizyt obsługi (ok. 320 s czasu gry; lekkie samoloty około dwukrotnie dłużej), liczony również podczas postoju na płycie. Po wygaśnięciu budżetu każda wizyta dolicza opóźnienie aż do zakończenia lotu; 30 jednostek to 1 minuta opóźnienia (FP). FP w wysokości 45 minut lub więcej oznacza zwolnienie.')}</p>
              <p className="wnote">{T('PALIWO: loty lądujące u Ciebie mają 15 minut paliwa od wejścia w sektor, pozostałe 60 minut. Przy mniej niż 8 minutach pilot zgłasza alarm paliwowy — sprowadź go wtedy na lądowanie na najbliższym lotnisku (lądowanie awaryjne EL); wypuszczenie go z sektora w alarmie obciąża wynik (EE).')}</p>
              <p className="wnote">{T('WYJŚCIA: samolot, który nie ląduje na Twoim lotnisku, musi opuścić sektor przez punkt wyjściowy z planu lotu (fix), na wysokości 4000 ft. Złe wyjście EX i wyjście w alarmie EE obciążają ocenę.')}</p>
              <p className="wnote">{T('OCZEKIWANIE: samolot, który ma lądować, sam krąży nad wieżą VOR, aż dostanie zgodę na lądowanie. Rozkaz HOLD (mocne przytrzymanie skrętu w bok lub klawisz H) każe maszynie krążyć w miejscu wydania rozkazu, dopóki nie dostanie nowego kursu.')}</p>
              <p className="wnote">{T('LOTNISKA: ATL — płaski teren, dobra pogoda, sama komunikacja odrzutowa; pas poziomy, lądowanie na zachód (270°). DEN — góry i zła pogoda; pas pionowy, lądowanie na północ (0°). FTW — bardzo duży ruch: DFW (pas poziomy, 270°) i Love Field DAL (pas poziomy, lądowanie na wschód 90°) z lekkimi samolotami. DCA — dwa pola: National (gate 10, pas poziomy (84,100), lądowanie na zachód 270°) oraz WSH/Dulles (gate 11, pas pionowy (228,140), lądowanie na północ 0°); wszystkie klasy prędkości. NYC — dwa lotniska: JFK (gate 10, poziomy, 270°) i LaGuardia (gate 11, pas ukośny NE, 45°); ciężki ruch tranzytowy.')}</p>
              <p className="wnote">{T('OCENA: CP — obsłużony lot, EL — lądowanie awaryjne, EX/EE — złe wyjście z sektora, CR — kolizja, CF — konflikt, FP — opóźnienie. Premia końcowa = 100 × (CP − FP + 2 × EL). Zwolnienie dyscyplinarne: dowolna katastrofa lub złe wyjście, CF powyżej 1 minuty albo FP co najmniej 45 minut.')}</p>
              <p className="wnote">{T('INSTRUKCJA PDF:')} <a href="https://drive.google.com/uc?export=download&id=1uE5LkBCQ_tdHGLwhJTOJ23BO4y4Uq3Mw" target="_blank" rel="noreferrer" style={{ color: '#ffd297', textDecoration: 'underline' }}>{T('Kennedy_Approach_org_papers.pdf')}</a></p>
              <p className="wnote">{T('INSTRUKCJA SKRÓCONA PDF:')} <a href="https://drive.google.com/uc?export=download&id=1PZagVp2j_BLBpIvBQa68Yv0QLKN4dSJ4" target="_blank" rel="noreferrer" style={{ color: '#ffd297', textDecoration: 'underline' }}>{T('Instructions_condensed.pdf')}</a></p>
            </div>
          </div>
        )}

        {phase === 'menu' && menuView === 'audio' && (
          <div className="wcard">
            <div className="whead">
              <h1 style={{ flex: 1 }}>AUDIO</h1>
              <div className="wheadBtns">
                <button type="button" className="wbtn small" onClick={click(() => switchMenuView('main'))}>{T('Wstecz')}</button>
              </div>
            </div>
            <ToggleRow language={settings.language} label={T('Efekty dźwiękowe')} value={!settings.muted}
              onChange={(v) => updateSettings({ muted: !v })} />
            <div className="ka-sliderrow">
              <span className="ka-rowlabel">{T('Głośność')}</span>
              <input
                type="range"
                min={0}
                max={100}
                value={Math.round(settings.volume * 100)}
                onChange={(e) => updateSettings({ volume: parseInt(e.target.value, 10) / 100 })}
              />
              <span className="ka-valuetext">{Math.round(settings.volume * 100)}%</span>
            </div>
            <ToggleRow language={settings.language} label={T('Dźwięki interfejsu')} value={settings.uiSounds}
              onChange={(v) => updateSettings({ uiSounds: v })} />
            <ToggleRow language={settings.language} label={T('Dźwięki radia')} value={settings.radioSounds}
              onChange={(v) => updateSettings({ radioSounds: v })} />
            <ToggleRow language={settings.language} label={T('Dźwięki alarmów')} value={settings.gameSounds}
              onChange={(v) => updateSettings({ gameSounds: v })} />
            <div className="wrow" role="group" aria-label="MOS chip model" style={{ marginTop: 8 }}>
              {SID_PROFILE_OPTIONS.map((o) => (
                <button
                  key={o.id}
                  type="button"
                  className={`wbtn ${settings.sidProfile === o.id ? 'on-green' : 'muted'}`}
                  style={{ flex: 1 }}
                  aria-pressed={settings.sidProfile === o.id}
                  onClick={click(() => updateSettings({ sidProfile: o.id }))}
                >
                  {o.label}
                </button>
              ))}
            </div>
            <div className="wrow" style={{ marginTop: 8 }}>
              <button type="button" className="wbtn" style={{ flex: 1 }}
                onClick={click(() => {
                  sid.confirm();
                  window.setTimeout(() => sid.radio(), 280);
                  window.setTimeout(() => sid.conflict(), 560);
                })}>
                {T('Test dźwięków')}
              </button>
            </div>
          </div>
        )}

        {phase === 'menu' && menuView === 'graphics' && (
          <div className="wcard">
            <div className="whead">
              <h1 style={{ flex: 1 }}>{T('GRAFIKA')}</h1>
              <div className="wheadBtns">
                <button type="button" className="wbtn small" onClick={click(() => { switchMenuView('main'); })}>{T('Wstecz')}</button>
              </div>
            </div>
            <ToggleRow language={settings.language} label={T('Pełny ekran')} value={isFs}
              onChange={(v) => { if (v !== isFs) toggleFullscreen(); }} />
            <div className="wrow" role="group" aria-label="C64 PALETTE" style={{ marginTop: 8 }}>
              {CRT_PALETTE_OPTIONS.map((o) => (
                <button
                  key={o.id}
                  type="button"
                  className={`wbtn ${settings.crtPalette === o.id ? 'on-green' : 'muted'}`}
                  style={{ flex: 1 }}
                  aria-pressed={settings.crtPalette === o.id}
                  onClick={click(() => updateSettings({ crtPalette: o.id }))}
                >
                  <span aria-hidden="true">{settings.crtPalette === o.id ? '\u2713' : ''}</span>{o.label}
                </button>
              ))}
            </div>
            <ToggleRow language={settings.language} label={T('CRT RASTER SHADER')} value={settings.crtEnabled}
              onChange={(v) => updateSettings({ crtEnabled: v })} />
            {settings.crtEnabled && (
              <>
                <ToggleRow language={settings.language} label={T('ANTIALIASING')} value={settings.crtAntialiasing}
                  onChange={(v) => updateSettings({ crtAntialiasing: v })} />
                <div className="ka-sliderrow">
                  <span className="ka-rowlabel">{T('RASTER WIDTH')} <b>{settings.crtRasterWidth.toFixed(1)}×</b></span>
                  <input type="range" min={0.5} max={2.5} step={0.1} value={settings.crtRasterWidth}
                    onChange={(e) => updateSettings({ crtRasterWidth: Number(e.target.value) })} />
                </div>
                <div className="ka-sliderrow">
                  <span className="ka-rowlabel">{T('CRT INTENSITY')} <b>{Math.round(settings.crtIntensity * 100)}%</b></span>
                  <input type="range" min={0} max={1} step={0.05} value={settings.crtIntensity}
                    onChange={(e) => updateSettings({ crtIntensity: Number(e.target.value) })} />
                </div>
                <div className="wrow" role="group" aria-label="DISPLAY COLOR" style={{ marginTop: 8 }}>
                  {CRT_COLOR_MODES.map((m) => (
                    <button
                      key={m.id}
                      type="button"
                      className={`wbtn ${settings.crtColorMode === m.id ? 'on-green' : 'muted'}`}
                      style={{ flex: 1 }}
                      aria-pressed={settings.crtColorMode === m.id}
                      onClick={click(() => updateSettings({ crtColorMode: m.id, ...CRT_PRESETS[m.id] }))}
                    >
                      {T(m.id === 'bw' ? 'CZARNO-BIAŁY' : m.id === 'mono' ? 'ZIELONY' : 'KOLOR')}
                    </button>
                  ))}
                </div>
              </>
            )}
          </div>
        )}

        {phase === 'eval' && ev && (
          <div className="wcard">
            <h1>{T('Ocena')}</h1>
            <div className="ka-verdict">{evVerdictText}</div>
            {ev.promotedToRk !== null && (
              <div className="ka-verdict sub">{T('Awans do GS')}{gsOfRk(ev.promotedToRk)}</div>
            )}
            <div className="ka-stats">
              {ev.crashes > 0 && <div><span>{T('Katastrofy')}</span><b>{ev.crashes}</b></div>}
              {ev.badExits > 0 && <div><span>{T('Błędne wyjścia')}</span><b>{ev.badExits}</b></div>}
              {ev.emergExits > 0 && <div><span>{T('Wyjścia z awarią')}</span><b>{ev.emergExits}</b></div>}
              {ev.conflictMinInt > 0 && <div><span>{T('Minuty konfliktów')}</span><b>{ev.conflictMinInt}</b></div>}
              {ev.delayMinInt > 0 && <div><span>{T('Minuty opóźnień')}</span><b>{ev.delayMinInt}</b></div>}
              {ev.completions > 0 && <div><span>{T('Obsłużone loty')}</span><b>{ev.completions}</b></div>}
              {ev.emergLandings > 0 && <div><span>{T('Lądowania awaryjne')}</span><b>{ev.emergLandings}</b></div>}
              {!ev.fired && !ev.abandoned && <div><span>{T('Pensja')}</span><b>${ev.salaryMo.toLocaleString()}</b></div>}
              {!ev.fired && !ev.abandoned && <div><span>{T('Premia')}</span><b>${ev.bonus.toLocaleString()}</b></div>}
              <div><span>{T('Suma kariery')}</span><b>${ev.careerTotal.toLocaleString()}</b></div>
            </div>
            <div className="wrows">
              <button type="button" className={`wopt ${evalSel === 1 ? 'sel' : ''}`}
                onMouseEnter={() => setEvalSel(1)} onClick={click(() => evalActivate(1))}>
                <span className="ka-name">{ev.continueCareer ? T('Kontynuuj karierę') : T('Nowa gra')}</span>
              </button>
              <button type="button" className={`wopt ${evalSel === 2 ? 'sel' : ''}`}
                onMouseEnter={() => setEvalSel(2)} onClick={click(() => evalActivate(2))}>
                <span className="ka-name">{T('Natychmiastowa powtórka')}</span>
              </button>
              <button type="button" className={`wopt ${evalSel === 3 ? 'sel' : ''}`}
                onMouseEnter={() => setEvalSel(3)} onClick={click(() => evalActivate(3))}>
                <span className="ka-name">{T('Zapisz powtórkę')}</span>
              </button>
              {ev.continueCareer && (
                <button type="button" className={`wopt ${evalSel === 4 ? 'sel' : ''}`}
                  onMouseEnter={() => setEvalSel(4)} onClick={click(() => evalActivate(4))}>
                  <span className="ka-name">{T('Restart całej gry')}</span>
                </button>
              )}
            </div>
          </div>
        )}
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
