// Kennedy Approach — fullscreen C64 presentation, one raster
// screen at a time (no OS-style windows):
//   TITLE (text screen) -> OPTIONS -> OFFERS -> radar -> EVALUATION
// exactly the 6.PRG flow, rendered from the original menu screen
// dumps (menus.ts).  Keyboard-first menus with cursor arrows,
// like the C64 menu games of the era; the radar itself is
// joystick/mouse driven on the aircraft, as in the original.
//
// Career logic is 6.PRG BASIC (l20 RK=1 per run; l100-160 options;
// l500-549 offers; l599-622 evaluation/pay; l700-751 eval options):
//   SK$(1..5)/T%(1..5) = TRAINEE 1h, GRAVEYARD 4h, AFTERNOON 13h,
//   MORNING 8h, PRIME TIME 5h; AR$(1..5) = ATL, FTW, DEN, DCA, NYC.
//   GS = RK+6, SL = (RK+1)*6000/yr.  MN (career total) starts at 0
//   when a skill is picked on OPTIONS (l160) and accumulates
//   SL/12 + bonus per shift.  Nothing persists between runs —
//   the original keeps the career in memory only (the port's
//   former localStorage RK was invented and has been removed).

import { useCallback, useEffect, useMemo, useRef, useState } from 'react';
import { RADARS } from './port/assets';
import { KennedyRadar, type ReplayEvent } from './port/sim';
import {
  buildTitleFrame, buildOptionsFrame, buildOffersFrame, buildEvalFrame,
  offerRange, offerSkill, salaryMoOfRk, type EvalScreenData, type ScreenFrame,
} from './port/menus';
import { renderFrame, W, H } from './port/vic';
import { sid } from './audio/sid';
import './App.css';

type Phase = 'title' | 'options' | 'offers' | 'radar' | 'eval';

interface HudSnap { paused: boolean; demo: boolean; turbo: boolean }

interface ShiftMeta { airportIdx: number; skill: number; rk: number }
interface SavedShift extends ShiftMeta { events: ReplayEvent[] }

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

  const [phase, setPhase] = useState<Phase>('title');
  const phaseRef = useRef<Phase>('title');
  phaseRef.current = phase;

  // career state (6.PRG: RK/MN in memory only)
  const [rk, setRk] = useState(1);
  const rkRef = useRef(1);
  const careerRef = useRef(0);
  const [careerTotal, setCareerTotal] = useState(0);
  void careerTotal;
  const [optionsDigit, setOptionsDigit] = useState(1);
  const [offerSel, setOfferSel] = useState(1); // 1-based airport index (MP)
  const airportIdxRef = useRef(0);
  const [hud, setHud] = useState<HudSnap | null>(null);
  const [evalData, setEvalData] = useState<EvalScreenData | null>(null);
  const [evalSel, setEvalSel] = useState(1);
  const [muted, setMuted] = useState(false);

  const shiftMetaRef = useRef<ShiftMeta>({ airportIdx: 0, skill: 1, rk: 1 });
  const lastShiftRef = useRef<SavedShift | null>(null);
  const isReplayRef = useRef(false);

  // ---- menu frames (original text screens, dynamically patched) ----
  const titleFrame = useMemo(() => buildTitleFrame(), []);
  const optionsFrame = useMemo(() => buildOptionsFrame(optionsDigit), [optionsDigit]);
  const offersBuilt = useMemo(() => buildOffersFrame(rk, offerSel), [rk, offerSel]);
  const evalBuilt = useMemo(
    () => (evalData ? buildEvalFrame({ ...evalData, selected: evalSel }) : null),
    [evalData, evalSel],
  );
  const frameRef = useRef<ScreenFrame>(titleFrame);
  frameRef.current =
    phase === 'options' ? optionsFrame :
    phase === 'offers' ? offersBuilt.frame :
    phase === 'eval' && evalBuilt ? evalBuilt.frame :
    titleFrame;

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

  // ---- flow (6.PRG) ----
  const enterOptions = useCallback(() => {
    // l100: RK clamped to 5 when (re)entering OPTIONS
    const clamped = Math.min(rkRef.current, 5);
    rkRef.current = clamped; setRk(clamped);
    setOptionsDigit(clamped);
    setPhase('options');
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
    airportIdxRef.current = idx;
    // a replay returns to the same EVALUATION screen afterwards
    // (l800 -> GOTO 700), so keep its data; a fresh shift clears it
    if (!opts?.replayEvents) setEvalData(null);
    setPhase('radar');
    if (demo) sid.demoStart(); else sid.confirm();
    requestAnimationFrame(pollHud);
  }, [pollHud]);

  const exitDemo = useCallback(() => {
    // demo film ends / is interrupted -> back to OPTIONS (l252)
    radarRef.current = null;
    setHud(null);
    enterOptions();
  }, [enterOptions]);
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

  const confirmSkill = useCallback((digit: number) => {
    // l160: RK=Z, SK=RK, MP=1, MN=0 -> offers
    rkRef.current = digit; setRk(digit);
    careerRef.current = 0; setCareerTotal(0);
    setOfferSel(offerRange(digit).m1);
    setPhase('offers');
    sid.confirm();
  }, []);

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
        setOfferSel(offerRange(rkRef.current).m1);
        setPhase('offers');
        sid.confirm();
      } else {
        // l750: AA=0, ZV=1 -> ZV=4 -> GOTO 100 (options)
        enterOptions();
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
      enterOptions();
    }
  }, [evalData, enterOptions, saveReplay, startShift]);

  // OPTIONS idle timeout -> demo attract (l100-111: A=1500 counts down)
  useEffect(() => {
    if (phase !== 'options') return;
    const t = setTimeout(() => startShift(0, { demo: true }), 30000);
    return () => clearTimeout(t);
  }, [phase, startShift]);

  // ---- keyboard: menus (6.PRG GET loops) + radar joystick keys ----
  useEffect(() => {
    const onKey = (e: KeyboardEvent) => {
      sid.ensure();
      if (e.code === 'KeyM') { toggleMute(); return; }
      const ph = phaseRef.current;
      if (ph === 'title') {
        e.preventDefault();
        enterOptions();
        return;
      }
      if (ph === 'options') {
        if (e.code.startsWith('Digit')) {
          const d = parseInt(e.code.slice(5), 10);
          if (d >= 1 && d <= 5) { setOptionsDigit(d); confirmSkill(d); }
          return;
        }
        switch (e.code) {
          case 'ArrowUp': case 'KeyW':
            e.preventDefault(); setOptionsDigit((v) => Math.min(5, v + 1)); sid.move(); break;
          case 'ArrowDown': case 'KeyS':
            e.preventDefault(); setOptionsDigit((v) => Math.max(1, v - 1)); sid.move(); break;
          case 'Enter': e.preventDefault(); confirmSkill(optionsDigit); break;
          case 'KeyD': startShift(0, { demo: true }); break;
          case 'KeyR': fileRef.current?.click(); break;
          case 'Escape': setPhase('title'); break;
        }
        return;
      }
      if (ph === 'offers') {
        const { m1, m2 } = offerRange(rkRef.current);
        if (e.code.startsWith('Digit')) {
          const d = parseInt(e.code.slice(5), 10);
          if (d >= m1 && d <= m2) startShift(d - 1);
          else sid.deny();
          return;
        }
        switch (e.code) {
          case 'ArrowUp': case 'KeyW':
            e.preventDefault(); setOfferSel((v) => Math.max(m1, v - 1)); sid.move(); break;
          case 'ArrowDown': case 'KeyS':
            e.preventDefault(); setOfferSel((v) => Math.min(m2, v + 1)); sid.move(); break;
          case 'Enter': e.preventDefault(); startShift(offerSel - 1); break;
          case 'Escape': enterOptions(); break;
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
  }, [confirmSkill, enterOptions, evalActivate, evalData, evalSel, offerSel, optionsDigit, pollHud, startShift, toggleMute]);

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
          // shift end: the clock runs T%(skill) hours from 01:50
          // (demo film ends into OPTIONS, a live shift into eval)
          if (r.clockSec >= r.shiftEndSec) {
            if (r.demo) exitDemoRef.current();
            else endShiftRef.current();
          }
          r.prepareFrame();
          renderFrame(r.work, r.color, r.regs, r.sprites(), img.data);
        } else {
          const f = frameRef.current;
          renderFrame(f.mem, f.color, f.regs, [], img.data);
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
  }, []);

  // ---- pointer: menu rows / joystick-on-aircraft ----
  const canvasPos = (e: React.PointerEvent<HTMLCanvasElement>) => {
    const rect = (e.target as HTMLCanvasElement).getBoundingClientRect();
    return { x: (e.clientX - rect.left) * W / rect.width, y: (e.clientY - rect.top) * H / rect.height };
  };
  const onCanvasPointerDown = (e: React.PointerEvent<HTMLCanvasElement>) => {
    sid.ensure();
    if (phase === 'title') { enterOptions(); return; }
    if (phase === 'options') { confirmSkill(optionsDigit); return; }
    if (phase === 'offers') {
      const { y } = canvasPos(e);
      const row = Math.floor(y / 8);
      const hit = offersBuilt.offers.find((o) => o.row === row);
      startShift(hit ? hit.ap1 - 1 : offerSel - 1);
      return;
    }
    if (phase === 'eval') {
      const { y } = canvasPos(e);
      const row = Math.floor(y / 8);
      const rows = evalBuilt?.itemRows ?? [];
      const idx = rows.findIndex((rw) => rw === row);
      evalActivate(idx >= 0 ? idx + 1 : evalSel);
      return;
    }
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

  const hint =
    phase === 'title' ? 'PRESS ANY KEY' :
    phase === 'options' ? '1-5 SKILL · ↑↓ ADJUST · ENTER CONFIRM · D DEMO · R REPLAY DISK' :
    phase === 'offers' ? '↑↓ SELECT · ENTER / 1-5 FLY · ESC BACK' :
    phase === 'eval' ? '↑↓ SELECT · ENTER CONFIRM' :
    hud?.demo ? 'DEMO FLIGHT · PRESS ANY KEY TO EXIT' :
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
      <div className="ka-footer">
        <span className="ka-hint">{hint}</span>
        <span className="ka-state">
          {hud?.paused && <span>PAUSED&nbsp;&nbsp;</span>}
          {hud?.turbo && <span>TURBO&nbsp;&nbsp;</span>}
          {phase === 'radar' && isReplayRef.current && <span>REPLAY&nbsp;&nbsp;</span>}
          <button type="button" className="ka-sound" onClick={() => { sid.ensure(); toggleMute(); }}>
            SOUND {muted ? 'OFF' : 'ON'} (M)
          </button>
        </span>
      </div>
    </div>
  );
}
