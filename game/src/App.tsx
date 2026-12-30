// Kennedy Approach — ONE native React menu panel before playing:
// skill level + airport offers + DEMO / REPLAY FROM DISK as real
// DOM buttons (the session's ground rule: everything chosen from
// the native web menu in React/JavaScript).  No sequential
// panels, no draggable windows, no raster-text menu screens.
// The canvas shows the title picture behind the menu and the
// radar during a shift; EVALUATION after the shift is one more
// native panel with buttons.  Keyboard shortcuts mirror the
// buttons.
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
import { KennedyRadar, SHIFT_HOURS, type ReplayEvent } from './port/sim';
import {
  offerRange, offerSkill, salaryMoOfRk, gsOfRk,
  SKILL_NAMES, AIRPORT_NAMES, type EvalScreenData,
} from './port/menus';
import { renderFrame, W, H, type VicRegs } from './port/vic';
import { sid } from './audio/sid';
import './App.css';

type Phase = 'menu' | 'radar' | 'eval';

interface HudSnap { paused: boolean; demo: boolean; turbo: boolean }

interface ShiftMeta { airportIdx: number; skill: number; rk: number }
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
  const offRef = useRef<HTMLCanvasElement | null>(null);
  const imgRef = useRef<ImageData | null>(null);
  const radarRef = useRef<KennedyRadar | null>(null);
  const endShiftRef = useRef<() => void>(() => {});
  const exitDemoRef = useRef<() => void>(() => {});
  const planeDragRef = useRef<{ startX: number; startY: number } | null>(null);
  const wheelThrottleRef = useRef(0);
  const fileRef = useRef<HTMLInputElement>(null);

  const [phase, setPhase] = useState<Phase>('menu');
  const phaseRef = useRef<Phase>('menu');
  phaseRef.current = phase;

  // career state (6.PRG: RK/MN in memory only)
  const [rk, setRk] = useState(1);
  const rkRef = useRef(1);
  const careerRef = useRef(0);
  const [, setCareerTotal] = useState(0);
  const [skillDigit, setSkillDigit] = useState(1); // selected skill level (RK candidate)
  const careerActiveRef = useRef(false);           // a career is in progress (MN kept)
  const [offerSel, setOfferSel] = useState(1);     // highlighted offer (1-based airport)
  const [hud, setHud] = useState<HudSnap | null>(null);
  const [evalData, setEvalData] = useState<EvalScreenData | null>(null);
  const [evalSel, setEvalSel] = useState(1);
  const [muted, setMuted] = useState(false);

  const shiftMetaRef = useRef<ShiftMeta>({ airportIdx: 0, skill: 1, rk: 1 });
  const lastShiftRef = useRef<SavedShift | null>(null);
  const isReplayRef = useRef(false);

  const titleFrame = useMemo(() => buildTitleFrame(), []);

  const pollHud = useCallback(() => {
    const r = radarRef.current;
    setHud(r ? { paused: r.paused, demo: r.demo, turbo: r.turbo } : null);
  }, []);

  useEffect(() => {
    if (phase !== 'radar') return;
    pollHud();
    const iv = setInterval(pollHud, 120);
    return () => clearInterval(iv);
  }, [phase, pollHud]);

  const toggleMute = useCallback(() => {
    setMuted((m) => { sid.setMuted(!m); return !m; });
  }, []);

  // ---- flow (6.PRG career in one menu panel) ----
  const enterMenu = useCallback((mode: 'new' | 'continue' | 'keep') => {
    if (mode === 'new') {
      // fresh career next start (l160 MN=0); skill clamped at OPTIONS (l100)
      careerActiveRef.current = false;
      setSkillDigit(Math.min(rkRef.current, 5));
    } else {
      // continue career (l751 -> offers) or demo return: keep RK/MN
      setSkillDigit(rkRef.current);
    }
    const { m1, m2 } = offerRange(mode === 'new' ? Math.min(rkRef.current, 5) : rkRef.current);
    setOfferSel((v) => Math.max(m1, Math.min(m2, v)));
    setPhase('menu');
  }, []);

  const startShift = useCallback((idx: number, opts?: { demo?: boolean; replaySkill?: number; replayEvents?: ReplayEvent[] }) => {
    const demo = !!opts?.demo;
    const sk = demo ? 1 : opts?.replaySkill ?? (offerSkill(rkRef.current, idx + 1) ?? 1);
    const r = new KennedyRadar(RADARS[idx], sk, demo);
    r.onEvent = (e) => {
      if (e === 'radio') sid.radio();
      else if (e === 'land') sid.land();
      else if (e === 'crash') sid.crash();
      else if (e === 'conflict') sid.conflict();
    };
    if (opts?.replayEvents) {
      r.replayEvents = opts.replayEvents;
      r.replaying = true;
      isReplayRef.current = true;
    } else {
      isReplayRef.current = false;
      if (!demo) r.recording = true;
    }
    shiftMetaRef.current = { airportIdx: idx, skill: sk, rk: rkRef.current };
    radarRef.current = r;
    // a replay returns to the same EVALUATION panel afterwards
    // (l800 -> GOTO 700), so keep its data; a fresh shift clears it
    if (!opts?.replayEvents) setEvalData(null);
    setPhase('radar');
    if (demo) sid.demoStart(); else sid.confirm();
    requestAnimationFrame(pollHud);
  }, [pollHud]);

  // fly from the menu: choosing a skill different from the current
  // career rank (or no career yet) starts a new career (l160 MN=0)
  const startFromMenu = useCallback((ap1: number) => {
    const sk = skillDigit;
    if (!careerActiveRef.current || sk !== rkRef.current) {
      rkRef.current = sk; setRk(sk);
      careerRef.current = 0; setCareerTotal(0);
      careerActiveRef.current = true;
    }
    setOfferSel(ap1);
    startShift(ap1 - 1);
  }, [skillDigit, startShift]);

  const exitDemo = useCallback(() => {
    // demo film ends / is interrupted -> back to the menu (l252)
    radarRef.current = null;
    setHud(null);
    enterMenu('keep');
  }, [enterMenu]);
  exitDemoRef.current = exitDemo;

  const endShift = useCallback(() => {
    const r = radarRef.current;
    if (!r) return;
    if (isReplayRef.current) {
      // l800: instant replay returns to the EVALUATION options
      // without redoing the accounting
      radarRef.current = null;
      setHud(null);
      setPhase('eval');
      return;
    }
    // keep the recorded inputs for instant/save replay (l800/l850)
    lastShiftRef.current = {
      airportIdx: shiftMetaRef.current.airportIdx,
      skill: shiftMetaRef.current.skill,
      rk: shiftMetaRef.current.rk,
      events: [...r.recorded],
    };
    // l982: CF=INT((C2+29)/30), FP=INT((V20+29)/30)
    const st = r.stats;
    const c2 = Math.round(st.conflictSec);
    const cf = Math.floor((c2 + 29) / 30);
    const fp = Math.floor((Math.round(st.delaySec) + 29) / 30);
    const slMo = salaryMoOfRk(shiftMetaRef.current.rk);
    let mn = careerRef.current + slMo; // l600: MN=MN+SL/12 always
    // l600: not fired iff CR+EE+EX=0 AND CF<=1 AND FP<45
    const fired = (st.crashes + st.emergExits + st.badExits) !== 0 || cf > 1 || fp >= 45;
    let bonus = 0;
    let promotedToRk: number | null = null;
    let newRk = rkRef.current;
    if (!fired) {
      if (c2 <= 30 && newRk !== 7) { newRk += 1; promotedToRk = newRk; } // l610/l615
      bonus = Math.max(0, 100 * (st.completions - fp + 2 * st.emergLandings)); // l620
      mn += bonus; // l622
    }
    careerRef.current = mn; setCareerTotal(mn);
    rkRef.current = newRk; setRk(newRk);
    setEvalData({
      crashes: st.crashes, badExits: st.badExits, emergExits: st.emergExits,
      conflictMinInt: cf, delayMinInt: fp,
      completions: st.completions, emergLandings: st.emergLandings,
      fired, promotedToRk, rk: shiftMetaRef.current.rk,
      salaryMo: slMo, bonus, careerTotal: mn,
      continueCareer: !fired, selected: 1,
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
      v: 1, airportIdx: s.airportIdx, skill: s.skill, rk: s.rk, events: s.events,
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
        enterMenu('continue');
        sid.confirm();
      } else {
        // l750: AA=0, ZV=1 -> ZV=4 -> GOTO 100 (options = the menu)
        enterMenu('new');
      }
    } else if (idx === 2) {
      // l800 INSTANT REPLAY
      const s = lastShiftRef.current;
      if (!s) { sid.deny(); return; }
      startShift(s.airportIdx, { replaySkill: s.skill, replayEvents: s.events });
    } else if (idx === 3) {
      // l850 SAVE REPLAY (to a file; then back to eval options)
      saveReplay();
    } else if (idx === 4) {
      // RESTART ENTIRE GAME -> GOTO 100
      enterMenu('new');
    }
  }, [evalData, enterMenu, saveReplay, startShift]);

  // ---- keyboard shortcuts mirroring the native menu buttons ----
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      sid.ensure();
      if (e.code === 'KeyM') { toggleMute(); return; }
      const ph = phaseRef.current;
      if (ph === 'menu') {
        const { m1, m2 } = offerRange(skillDigit);
        if (e.code.startsWith('Digit')) {
          const d = parseInt(e.code.slice(5), 10);
          if (d >= 1 && d <= 5) { setSkillDigit(d); setOfferSel((v) => Math.max(offerRange(d).m1, Math.min(offerRange(d).m2, v))); sid.move(); }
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
      if (e.code === 'Escape') { endShiftRef.current(); return; }
      if (!JOY.includes(e.code)) return;
      e.preventDefault();
      if (e.code === 'F1') { r.paused = !r.paused; pollHud(); return; }
      if (e.code === 'Tab') { if (!e.repeat) { r.cycleSelection(e.shiftKey ? -1 : 1); r.cursorToSelection(); } pollHud(); return; }
      if (!r.selected()) r.cycleSelection(1);
      switch (e.code) {
        case 'ArrowLeft': case 'KeyA': r.turnSelected(-45); break;
        case 'ArrowRight': case 'KeyD': r.turnSelected(45); break;
        case 'ArrowUp': case 'KeyW': r.altitudeSelected(500); break;
        case 'ArrowDown': case 'KeyS': r.altitudeSelected(-500); break;
        case 'Space': r.turbo = true; if (!e.repeat) r.fireSelected(); break;
        case 'Enter': if (!e.repeat) r.landSelected(); break;
        case 'KeyH': if (!e.repeat) r.holdSelected(); break;
        case 'Backspace': if (!e.repeat) r.exitSelected(); break;
      }
      pollHud();
    };
    const onKeyUp = (e: KeyboardEvent) => {
      if (e.code === 'Space' && radarRef.current) radarRef.current.turbo = false;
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
  }, [evalActivate, evalData, evalSel, offerSel, pollHud, skillDigit, startFromMenu, startShift, toggleMute]);

  // ---- render loop: PAL 50 Hz fixed-step sim + VIC frame ----
  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;
    const ctx = canvas.getContext('2d')!;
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
    const loop = (t: number) => {
      const dt = Math.min(0.05, (t - last) / 1000);
      last = t;
      const r = radarRef.current;
      try {
        if (phaseRef.current === 'radar' && r) {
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
          r.prepareFrame();
          renderFrame(r.work, r.color, r.regs, r.sprites(), img.data);
        } else {
          renderFrame(titleFrame.mem, titleFrame.color, titleFrame.regs, [], img.data);
        }
      } catch (err) {
        if (!loopErrShown) { loopErrShown = true; console.error('render loop error (loop kept alive):', err); }
      }
      offCtx.putImageData(img, 0, 0);
      ctx.imageSmoothingEnabled = false;
      ctx.drawImage(offRef.current!, 0, 0, canvas.width, canvas.height);
      raf = requestAnimationFrame(loop);
    };
    raf = requestAnimationFrame(loop);
    return () => cancelAnimationFrame(raf);
  }, [titleFrame]);

  // ---- pointer on the radar canvas: joystick-on-aircraft ----
  const canvasPos = (e: React.PointerEvent<HTMLCanvasElement>) => {
    const rect = (e.target as HTMLCanvasElement).getBoundingClientRect();
    return { x: (e.clientX - rect.left) * W / rect.width, y: (e.clientY - rect.top) * H / rect.height };
  };
  const onCanvasPointerDown = (e: React.PointerEvent<HTMLCanvasElement>) => {
    sid.ensure();
    if (phase !== 'radar') return; // menus are DOM buttons
    const r = radarRef.current;
    if (!r) return;
    if (r.demo) { exitDemo(); return; }
    const { x, y } = canvasPos(e);
    const pick = r.pickNearest(x, y);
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
        const j = JSON.parse(txt) as { airportIdx?: number; skill?: number; events?: ReplayEvent[] };
        if (typeof j.airportIdx !== 'number' || j.airportIdx < 0 || j.airportIdx > 4 ||
            typeof j.skill !== 'number' || !Array.isArray(j.events)) throw new Error('bad replay');
        startShift(j.airportIdx, { replaySkill: j.skill, replayEvents: j.events });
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

  // offers for the selected skill (6.PRG l500-515)
  const { m1, m2 } = offerRange(skillDigit);
  const offers = [];
  for (let ap1 = m1; ap1 <= m2; ap1++) {
    const sk = offerSkill(skillDigit, ap1) ?? 1;
    offers.push({ ap1, code: RADARS[ap1 - 1].code, name: AIRPORT_NAMES[ap1 - 1], skill: sk });
  }
  void rk;

  const ev = evalData;
  const evNoErrors = !!ev && ev.crashes + ev.badExits + ev.emergExits + ev.conflictMinInt + ev.delayMinInt === 0;
  const evVerdict = !ev ? '' : ev.fired ? "YOU'VE BEEN FIRED !" :
    evNoErrors ? 'CONGRATULATIONS, NO ERRORS !' : 'GOOD WORK !';

  const hint =
    phase === 'menu' ? 'CHOOSE SKILL LEVEL, THEN CLICK AN AIRPORT TO FLY' :
    phase === 'eval' ? 'EVALUATION — CHOOSE AN OPTION' :
    hud?.demo ? 'DEMO FLIGHT · CLICK OR PRESS ANY KEY TO EXIT' :
    'DRAG = STICK · WHEEL = ALTITUDE · TAB NEXT · ENTER LAND · H HOLD · SPACE TURBO · F1 PAUSE · ESC END SHIFT';

  return (
    <div className="app">
      <canvas
        ref={canvasRef}
        className="game-screen"
        width={960}
        height={600}
        onPointerDown={onCanvasPointerDown}
        onPointerMove={onCanvasPointerMove}
        onPointerUp={onCanvasPointerUp}
        onPointerCancel={onCanvasPointerUp}
        onWheel={onCanvasWheel}
        onContextMenu={(e) => e.preventDefault()}
      />
      <input ref={fileRef} type="file" accept=".json,application/json" style={{ display: 'none' }} onChange={onReplayFile} />

      {/* ---------- ONE native web menu panel (React/DOM) ---------- */}
      <div className="ka-overlay">
        {phase === 'menu' && (
          <div className="ka-panel">
            <h1>KENNEDY APPROACH</h1>
            <p className="ka-sub">by Andy Hollis · MicroProse 1985</p>

            <p className="ka-label">SKILL LEVEL</p>
            <div className="ka-skillrow">
              {[1, 2, 3, 4, 5].map((n) => (
                <button
                  key={n}
                  type="button"
                  className={`ka-btn skill ${skillDigit === n ? 'on' : ''}`}
                  onClick={click(() => pickSkill(n))}
                >
                  <b>{n}</b>
                  <span>{SKILL_NAMES[n - 1]}</span>
                  <small>{SHIFT_HOURS[n - 1]}h</small>
                </button>
              ))}
            </div>
            <p className="ka-sub2">RATING GS {gsOfRk(skillDigit)} · SALARY ${salaryMoOfRk(skillDigit) * 12}/YR</p>

            <p className="ka-label">JOB OFFERS — CLICK AN AIRPORT TO FLY</p>
            <div className="ka-list">
              {offers.map((o) => (
                <button
                  key={o.ap1}
                  type="button"
                  className={`ka-btn choice ${offerSel === o.ap1 ? 'on' : ''}`}
                  onMouseEnter={() => setOfferSel(o.ap1)}
                  onClick={click(() => startFromMenu(o.ap1))}
                >
                  <span className="ka-code">{o.code}</span>
                  <span className="ka-main">
                    <span>{o.ap1}) {o.name}</span>
                    <span className="ka-pay">{SKILL_NAMES[o.skill - 1]} · {SHIFT_HOURS[o.skill - 1]}h shift</span>
                  </span>
                  <span className="ka-go">FLY →</span>
                </button>
              ))}
            </div>

            <div className="ka-row">
              <button type="button" className="ka-btn" onClick={click(() => startShift(0, { demo: true }))}>DEMO FLIGHT</button>
              <button type="button" className="ka-btn" onClick={click(() => fileRef.current?.click())}>REPLAY FROM DISK</button>
            </div>
            <p className="ka-blurb">
              In the radar: click a plane and drag like a joystick —
              left/right turns, up/down climbs or descends; full down on final lands it.
            </p>
          </div>
        )}

        {phase === 'eval' && ev && (
          <div className="ka-panel">
            <h2>EVALUATION</h2>
            <div className={`ka-verdict ${ev.fired ? 'bad' : 'good'}`}>{evVerdict}</div>
            {ev.promotedToRk !== null && (
              <div className="ka-verdict good">YOU'VE BEEN PROMOTED TO GS{gsOfRk(ev.promotedToRk)}!</div>
            )}
            <div className="ka-stats">
              {ev.crashes > 0 && <div><span>CRASH(ES)</span><b>{ev.crashes}</b></div>}
              {ev.badExits > 0 && <div><span>BAD EXIT(S)</span><b>{ev.badExits}</b></div>}
              {ev.emergExits > 0 && <div><span>EXIT(S) WITH EMERGENCY</span><b>{ev.emergExits}</b></div>}
              {ev.conflictMinInt > 0 && <div><span>MINUTE(S) CONFLICT</span><b>{ev.conflictMinInt}</b></div>}
              {ev.delayMinInt > 0 && <div><span>MINUTES(S) FLIGHT DELAYS</span><b>{ev.delayMinInt}</b></div>}
              {ev.completions > 0 && <div><span>FLIGHT COMPLETIONS</span><b>{ev.completions}</b></div>}
              {ev.emergLandings > 0 && <div><span>EMERGENCY LANDINGS</span><b>{ev.emergLandings}</b></div>}
              {!ev.fired && <div><span>SALARY</span><b>${ev.salaryMo.toLocaleString()}</b></div>}
              {!ev.fired && <div><span>BONUS</span><b>${ev.bonus.toLocaleString()}</b></div>}
              <div><span>CAREER TOTAL</span><b>${ev.careerTotal.toLocaleString()}</b></div>
            </div>
            <div className="ka-list">
              <button type="button" className={`ka-btn choice ${evalSel === 1 ? 'on' : ''}`}
                onMouseEnter={() => setEvalSel(1)} onClick={click(() => evalActivate(1))}>
                1) {ev.continueCareer ? 'CONTINUE CAREER' : 'NEW GAME'}
              </button>
              <button type="button" className={`ka-btn choice ${evalSel === 2 ? 'on' : ''}`}
                onMouseEnter={() => setEvalSel(2)} onClick={click(() => evalActivate(2))}>
                2) INSTANT REPLAY
              </button>
              <button type="button" className={`ka-btn choice ${evalSel === 3 ? 'on' : ''}`}
                onMouseEnter={() => setEvalSel(3)} onClick={click(() => evalActivate(3))}>
                3) SAVE REPLAY
              </button>
              {ev.continueCareer && (
                <button type="button" className={`ka-btn choice ${evalSel === 4 ? 'on' : ''}`}
                  onMouseEnter={() => setEvalSel(4)} onClick={click(() => evalActivate(4))}>
                  4) RESTART ENTIRE GAME
                </button>
              )}
            </div>
          </div>
        )}
      </div>

      <div className="ka-footer">
        <span className="ka-hint">{hint}</span>
        <span className="ka-state">
          {phase === 'radar' && hud?.demo && (
            <button type="button" className="ka-fbtn" onClick={click(exitDemo)}>EXIT DEMO</button>
          )}
          {phase === 'radar' && hud && !hud.demo && (
            <>
              <button type="button" className="ka-fbtn"
                onClick={click(() => { const r = radarRef.current; if (r) { r.paused = !r.paused; pollHud(); } })}>
                {hud?.paused ? 'RESUME' : 'PAUSE'}
              </button>
              <button type="button" className="ka-fbtn danger" onClick={click(() => endShiftRef.current())}>
                END SHIFT
              </button>
            </>
          )}
          {hud?.paused && <span>PAUSED&nbsp;&nbsp;</span>}
          {hud?.turbo && <span>TURBO&nbsp;&nbsp;</span>}
          {phase === 'radar' && isReplayRef.current && <span>REPLAY&nbsp;&nbsp;</span>}
          <button type="button" className="ka-sound" onClick={click(toggleMute)}>
            SOUND {muted ? 'OFF' : 'ON'} (M)
          </button>
        </span>
      </div>
    </div>
  );
}
