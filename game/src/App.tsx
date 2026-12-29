// Kennedy Approach — Locomotion-style shell: ONE screen.
// The C64 game canvas (title picture with the huge jet / radar) fills the
// background; everything else lives in draggable React windows on top.
// Fully mouse-operable: no access codes, no required typing.

import { useCallback, useEffect, useRef, useState, type ReactNode } from 'react';
import { TITLE_PIC, RADARS } from './port/assets';
import { KennedyRadar, TYPE_KTS, type Aircraft } from './port/sim';
import { renderFrame, W, H, type VicRegs } from './port/vic';
import './App.css';

// 6.PRG BASIC career logic (l20 RK=1; DATA l31; airports l34;
// offers l500-515; GS/SL l100/599ff):
//   SK$(1..5)/T%(1..5) = TRAINEE 1h, GRAVEYARD 4h, AFTERNOON 13h,
//   MORNING 8h, PRIME TIME 5h; AR$(1..5) = ATL, FTW, DEN, DCA, NYC
//   (same order as RADARS).  GS = RK+6 (RK clamped to 5 for GS),
//   salary SL = (RK+1)*6000/yr, paid SL/12 per month.
//   Offers: M1=1 (RK>5: (RK-5)*2+1), M2=5 (RK<3: RK*2); the shift
//   skill at airport I (1-based) is S1 = RK-INT((I+1)/2)+1.  RK=1
//   offers only ATL/FTW TRAINEE — no all-airport unlocks.
const SKILL_NAMES = ['TRAINEE', 'GRAVEYARD', 'AFTERNOON', 'MORNING', 'PRIME TIME'];
const SHIFT_HOURS = [1, 4, 13, 8, 5];
const gsOfRk = (rk: number) => Math.min(rk, 5) + 6;
const salaryMoOfRk = (rk: number) => Math.floor(((rk + 1) * 6000) / 12);
function offerSkill(rk: number, ap1: number): number | null {
  const m1 = rk > 5 ? (rk - 5) * 2 + 1 : 1;
  const m2 = rk < 3 ? rk * 2 : 5;
  if (ap1 < m1 || ap1 > m2) return null;
  return rk - Math.floor((ap1 + 1) / 2) + 1;
}

type Phase = 'title' | 'options' | 'offers' | 'radar' | 'eval';

interface WinState { x: number; y: number; open: boolean; z: number }
type WinMap = Record<string, WinState>;

interface HudSnap {
  aircraft: Aircraft[];
  selectedId: number | null;
  clock: string;
  msg: string;
  landings: number;
  crashes: number;
  conflictMin: number;
  paused: boolean;
  demo: boolean;
  turbo: boolean;
}

interface EvalData {
  landings: number; crashes: number; conflictMin: number; delayMin: number;
  earned: number; verdict: string; airportName: string; skill: number;
}

// ---- title picture (huge plane bitmap, byte-exact dump) ----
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

// ---- draggable window (Locomotion chrome) ----
function Win(props: {
  title: string; state: WinState; width?: number;
  onFocus: () => void; onClose?: () => void; onMove: (x: number, y: number) => void;
  children: ReactNode;
}) {
  const dragRef = useRef<{ dx: number; dy: number } | null>(null);
  if (!props.state.open) return null;
  const startDrag = (e: React.PointerEvent<HTMLDivElement>) => {
    props.onFocus();
    dragRef.current = { dx: e.clientX - props.state.x, dy: e.clientY - props.state.y };
    (e.target as HTMLElement).setPointerCapture(e.pointerId);
  };
  const moveDrag = (e: React.PointerEvent<HTMLDivElement>) => {
    if (!dragRef.current) return;
    const x = Math.min(Math.max(e.clientX - dragRef.current.dx, -40), window.innerWidth - 80);
    const y = Math.min(Math.max(e.clientY - dragRef.current.dy, 0), window.innerHeight - 40);
    props.onMove(x, y);
  };
  const endDrag = () => { dragRef.current = null; };
  return (
    <div
      className="win"
      style={{ left: props.state.x, top: props.state.y, width: props.width ?? 300, zIndex: props.state.z }}
      onPointerDown={props.onFocus}
    >
      <div
        className="win-head"
        onPointerDown={startDrag}
        onPointerMove={moveDrag}
        onPointerUp={endDrag}
        style={{ touchAction: 'none' }}
      >
        <span className="win-title">{props.title}</span>
        {props.onClose && (
          <button
            className="win-close"
            onPointerDown={(e) => e.stopPropagation()}
            onClick={props.onClose}
            aria-label="close"
          >
            ×
          </button>
        )}
      </div>
      <div className="win-body">{props.children}</div>
    </div>
  );
}

export default function App() {
  const canvasRef = useRef<HTMLCanvasElement>(null);
  const offRef = useRef<HTMLCanvasElement | null>(null);
  const imgRef = useRef<ImageData | null>(null);
  const radarRef = useRef<KennedyRadar | null>(null);
  const planeDragRef = useRef<{ startX: number; startY: number } | null>(null);
  const wheelThrottleRef = useRef(0);
  const titleFrameRef = useRef(buildTitleFrame());

  const [phase, setPhase] = useState<Phase>('title');
  const phaseRef = useRef<Phase>('title');
  phaseRef.current = phase;

  const [rk, setRk] = useState(() => {
    try { return Math.max(1, Math.min(5, parseInt(localStorage.getItem('ka_rk') || '1', 10) || 1)); }
    catch { return 1; }
  });
  const [shiftSkill, setShiftSkill] = useState(1); // offer skill (1..5) of the current/last shift
  const [airportIdx, setAirportIdx] = useState(0);
  const [hud, setHud] = useState<HudSnap | null>(null);
  const [evalData, setEvalData] = useState<EvalData | null>(null);

  const zTop = useRef(10);
  const centerPos = (w: number, hApprox: number) => ({
    x: Math.max(8, (window.innerWidth - w) / 2),
    y: Math.max(8, (window.innerHeight - hApprox) / 2),
  });
  const [wins, setWins] = useState<WinMap>(() => {
    const c = centerPos(340, 230);
    return {
      welcome: { x: c.x, y: c.y + 120, open: true, z: 11 },
      options: { x: c.x, y: c.y, open: false, z: 10 },
      offers: { x: c.x, y: c.y - 40, open: false, z: 10 },
      aircraft: { x: 14, y: 90, open: false, z: 10 },
      control: { x: window.innerWidth - 300, y: 90, open: false, z: 10 },
      status: { x: window.innerWidth - 300, y: window.innerHeight - 230, open: false, z: 10 },
      eval: { x: c.x, y: c.y, open: false, z: 10 },
    };
  });

  const setWin = useCallback((id: string, patch: Partial<WinState>) => {
    setWins((prev) => ({ ...prev, [id]: { ...prev[id], ...patch } }));
  }, []);
  const focusWin = useCallback((id: string) => {
    setWins((prev) => ({ ...prev, [id]: { ...prev[id], z: ++zTop.current } }));
  }, []);
  const openWin = useCallback((id: string, at?: { x: number; y: number }) => {
    setWins((prev) => ({
      ...prev,
      [id]: { ...prev[id], open: true, z: ++zTop.current, ...(at ?? {}) },
    }));
  }, []);
  const closeWin = useCallback((id: string) => setWin(id, { open: false }), [setWin]);

  // ---- HUD snapshot polling ----
  const pollHud = useCallback(() => {
    const r = radarRef.current;
    if (!r) { setHud(null); return; }
    const t = Math.floor(r.clockSec);
    const hh = String(((t / 3600) | 0) % 24).padStart(2, '0');
    const mm = String(((t / 60) | 0) % 60).padStart(2, '0');
    const ss = String(t % 60).padStart(2, '0');
    setHud({
      aircraft: [...r.aircraft],
      selectedId: r.selectedId,
      clock: `${hh}:${mm}:${ss}`,
      msg: r.msgT > 0 ? r.msg : '',
      landings: r.stats.landings,
      crashes: r.stats.crashes,
      conflictMin: r.stats.conflictMin,
      paused: r.paused,
      demo: r.demo,
      turbo: r.turbo,
    });
  }, []);

  useEffect(() => {
    if (phase !== 'radar') return;
    pollHud();
    const iv = setInterval(pollHud, 120);
    return () => clearInterval(iv);
  }, [phase, pollHud]);

  // ---- joystick-style control, like the C64 original ----
  // stick left/right = heading, stick up/down = altitude,
  // fire (SPACE tap) = transmit, SPACE held = time acceleration
  // (turbo, like the original), TAB = next aircraft, ENTER = land.
  useEffect(() => {
    const JOY = ['ArrowLeft', 'ArrowRight', 'ArrowUp', 'ArrowDown', 'KeyA', 'KeyD', 'KeyW', 'KeyS', 'Space', 'Tab', 'Enter', 'Backspace', 'KeyH', 'F1'];
    const onKey = (e: KeyboardEvent) => {
      if (phaseRef.current !== 'radar') return;
      const r = radarRef.current;
      if (!r) return;
      if (r.demo) r.demo = false; // any key takes control from the demo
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
      if (JOY.includes(e.code)) e.preventDefault();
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
  }, [pollHud]);

  // ---- render loop ----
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
    let palAcc = 0; // PAL is 50 Hz: step the sim in fixed 20 ms ticks
    const loop = (t: number) => {
      const dt = Math.min(0.05, (t - last) / 1000);
      last = t;
      const r = radarRef.current;
      try {
      if (phaseRef.current === 'radar' && r) {
        if (!r.paused) {
          palAcc += dt;
          let n = 0;
          while (palAcc >= 0.02 && n < 4) { r.update(0.02); palAcc -= 0.02; n++; }
          if (palAcc >= 0.02) palAcc = 0; // drop backlog instead of spiralling
        }
        r.prepareFrame();
        renderFrame(r.work, r.color, r.regs, r.sprites(), img.data);
      } else {
        const tf = titleFrameRef.current;
        renderFrame(tf.mem, tf.color, tf.regs, [], img.data);
      }
      } catch (err) {
        // never let one stray exception freeze the screen/mouse
        if (!loopErrShown) { loopErrShown = true; console.error('render loop error (loop kept alive):', err); }
      }
      offCtx.putImageData(img, 0, 0);
      ctx.imageSmoothingEnabled = false;
      ctx.drawImage(offRef.current!, 0, 0, canvas.width, canvas.height);
      // The status bar (clock, labels, values, - DEMO -, radio strip) is
      // rendered into the bitmap itself by prepareFrame() with the
      // original X.PRG charset glyphs — no canvas overlay.
      raf = requestAnimationFrame(loop);
    };
    raf = requestAnimationFrame(loop);
    return () => cancelAnimationFrame(raf);
  }, []);

  // ---- flow ----
  const goOptions = useCallback(() => {
    setPhase('options');
    closeWin('welcome');
    openWin('options', centerPos(360, 320));
  }, [closeWin, openWin]);

  const goOffers = useCallback(() => {
    setPhase('offers');
    closeWin('options');
    openWin('offers', centerPos(380, 360));
  }, [closeWin, openWin]);

  const startRadar = useCallback((idx: number, demo: boolean) => {
    const sk = demo ? 1 : (offerSkill(rk, idx + 1) ?? 1);
    setShiftSkill(sk);
    radarRef.current = new KennedyRadar(RADARS[idx], sk, demo);
    setAirportIdx(idx);
    setEvalData(null);
    setPhase('radar');
    closeWin('welcome'); closeWin('options'); closeWin('offers'); closeWin('eval');
    // control is ON the aircraft: hold FIRE on a plane and drag
    // (left/right = turn, up/down = altitude), release = transmit;
    // wheel also steps altitude — windows stay closed; toolbar can open them
    requestAnimationFrame(pollHud);
  }, [rk, closeWin, openWin, pollHud]);

  const endShift = useCallback(() => {
    const r = radarRef.current;
    if (!r) return;
    // 6.PRG l599-622: FP=INT((delayMin+29)/30); fired if crashes>0 or
    // conflict minutes >1 or FP>=45; pay = SL/12 + max(0, 100*(CP-FP))
    // (the EL emergency-landings term has no port counterpart yet, =0);
    // promotion if !fired, conflictMin<=30 and RK<5 -> RK+1 (l100 clamps RK to 5); fired -> RK=1.
    const fp = Math.floor((r.stats.delayMin + 29) / 30);
    const fired = r.stats.crashes > 0 || r.stats.conflictMin > 1 || fp >= 45;
    const earned = salaryMoOfRk(rk) + Math.max(0, 100 * (r.stats.landings - fp));
    const verdict = fired ? "YOU'VE BEEN FIRED !" :
      r.stats.crashes === 0 && fp === 0 && r.stats.conflictMin === 0
        ? 'CONGRATULATIONS, NO ERRORS !' : 'GOOD WORK !';
    const newRk = fired ? 1 : (r.stats.conflictMin <= 30 && rk < 5 ? rk + 1 : rk);
    if (newRk !== rk) {
      setRk(newRk);
      try { localStorage.setItem('ka_rk', String(newRk)); } catch { /* ignore */ }
    }
    setEvalData({
      landings: r.stats.landings, crashes: r.stats.crashes,
      conflictMin: r.stats.conflictMin, delayMin: r.stats.delayMin,
      earned, verdict, airportName: RADARS[airportIdx].name, skill: shiftSkill,
    });
    radarRef.current = null;
    setHud(null);
    setPhase('eval');
    closeWin('aircraft'); closeWin('control'); closeWin('status');
    openWin('eval', centerPos(360, 300));
  }, [rk, shiftSkill, airportIdx, closeWin, openWin]);

  const backToTitle = useCallback(() => {
    radarRef.current = null;
    setHud(null);
    setPhase('title');
    closeWin('options'); closeWin('offers'); closeWin('eval'); closeWin('aircraft');
    closeWin('control'); closeWin('status');
    openWin('welcome', centerPos(340, 230));
  }, [closeWin, openWin]);

  const exitDemo = useCallback(() => {
    radarRef.current = null;
    setHud(null);
    setPhase('options');
    closeWin('aircraft'); closeWin('control'); closeWin('status');
    openWin('options', centerPos(360, 320));
  }, [closeWin, openWin]);

  // Joystick control ON the aircraft (no windows): press on a plane =
  // FIRE held; drag left/right = turn (45° steps), up/down = climb/
  // descend (500 ft steps); release = transmit (radio readback).
  // The wheel steps altitude by 500 ft (and transmits).
  const canvasPos = (e: React.PointerEvent<HTMLCanvasElement>) => {
    const rect = (e.target as HTMLCanvasElement).getBoundingClientRect();
    return { x: (e.clientX - rect.left) * W / rect.width, y: (e.clientY - rect.top) * H / rect.height };
  };
  const onCanvasPointerDown = (e: React.PointerEvent<HTMLCanvasElement>) => {
    if (phase === 'title') { goOptions(); return; }
    if (phase !== 'radar') return;
    const r = radarRef.current;
    if (!r) return;
    if (r.demo) r.demo = false; // any click takes control from the demo
    const { x, y } = canvasPos(e);
    const pick = r.pickNearest(x, y);
    if (!pick) { r.select(null); r.setCursorFree(x, y); pollHud(); return; } // FIRE off-aircraft: free cursor stays at the pointer
    r.select(pick);
    (e.target as HTMLCanvasElement).setPointerCapture(e.pointerId);
    planeDragRef.current = { startX: x, startY: y };
    r.beginFire(); // FIRE held on the aircraft (stick neutral anchored here)
    pollHud();
  };
  const onCanvasPointerMove = (e: React.PointerEvent<HTMLCanvasElement>) => {
    const r = radarRef.current;
    if (!r) return;
    const { x, y } = canvasPos(e);
    const d = planeDragRef.current;
    if (!d) { if (phase === 'radar') r.setCursorFree(x, y); return; }
    r.setCursorFree(x, y); // the cursor frame follows the pointer even mid-drag
    r.fireDrag(x - d.startX, y - d.startY);
  };
  const onCanvasPointerUp = () => {
    const r = radarRef.current;
    const d = planeDragRef.current;
    planeDragRef.current = null;
    if (!r || !d) return;
    r.endFire(); // release FIRE = transmit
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

  const cmd = (fn: (r: KennedyRadar) => void) => () => {
    const r = radarRef.current;
    if (!r) return;
    fn(r);
    pollHud();
  };

  // plain-language aircraft state for the traffic/control windows
  // (so it is always clear what a selected aircraft is doing now)
  const acState = (a: Aircraft): string =>
    a.state === 'ROLLOUT' ? 'ROLLOUT' :
    a.state === 'TAXI' ? 'TAXIING' :
    a.state === 'TAXI_OUT' ? 'TAXIING OUT' :
    a.state === 'TAKEOFF' ? 'TAKEOFF' :
    a.state === 'LANDING' ? 'LANDING' :
    a.holding ? 'HOLDING' :
    a.landing ? 'ON APPROACH' :
    a.mode === 'MANUAL' ? 'MANUAL (VECTORING)' :
    (a.destIsAirport ? 'ENROUTE ↓' : 'ENROUTE ↑');
  const sel = hud?.aircraft.find((a) => a.id === hud.selectedId) ?? null;
  const radar = radarRef.current;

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
        style={{ cursor: phase === 'radar' ? 'none' : 'default' }}
        onContextMenu={(e) => e.preventDefault()}
      />

      {/* ---------- WELCOME ---------- */}
      <Win title="KENNEDY APPROACH" state={wins.welcome} width={340}
        onFocus={() => focusWin('welcome')} onMove={(x, y) => setWin('welcome', { x, y })}>
        <p className="blurb">
          You are an air-traffic controller on a busy evening shift.
          Click an aircraft on the radar to select it, then fly it like a C64
          joystick: hold and drag — the stick works live as you deflect it:
          left/right = heading, up/down = altitude. Inbound flights circle
          in a holding pattern at the VOR when they arrive; deflect the
          altitude all the way down on final and they descend to land.
          Guide them onto the runway!
        </p>
        <div className="btn-row">
          <button className="btn primary big" onClick={goOptions}>▶ START</button>
          <button className="btn" onClick={() => startRadar(0, true)}>DEMO FLIGHT</button>
        </div>
        <p className="hint">mouse: drag = heading/altitude (live) · drag to 0 on final = descend &amp; land · wheel = altitude · keys: ←/→/↑/↓ · SPACE transmit · TAB next plane · ENTER land · H circle · F1 pause</p>
      </Win>

      {/* ---------- OPTIONS ---------- */}
      <Win title="OPTIONS — CAREER RANK (RK)" state={wins.options} width={360}
        onFocus={() => focusWin('options')} onClose={() => backToTitle()}
        onMove={(x, y) => setWin('options', { x, y })}>
        <div className="skill-list">
          {[1, 2, 3, 4, 5].map((n) => (
            <button
              key={n}
              className={`skill-row ${rk === n ? 'on' : ''}`}
              onClick={() => { setRk(n); try { localStorage.setItem('ka_rk', String(n)); } catch { /* ignore */ } }}
            >
              <span className="skill-num">{n}</span>
              <span className="skill-name">Controller rank RK</span>
              <span className="skill-pay">GS {gsOfRk(n)} · ${salaryMoOfRk(n).toLocaleString()}/mo</span>
            </button>
          ))}
        </div>
        <div className="btn-row">
          <button className="btn primary" onClick={goOffers}>JOB OFFERS →</button>
          <button className="btn" onClick={() => startRadar(0, true)}>DEMO</button>
          <button className="btn" onClick={backToTitle}>BACK</button>
        </div>
      </Win>

      {/* ---------- JOB OFFERS ---------- */}
      <Win title="JOB OFFERS" state={wins.offers} width={380}
        onFocus={() => focusWin('offers')} onClose={() => { closeWin('offers'); setPhase('options'); openWin('options', centerPos(360, 320)); }}
        onMove={(x, y) => setWin('offers', { x, y })}>
        <p className="blurb">Offers depend on your rank RK {rk} (6.PRG l500-515) — airports not yet offered to you stay locked.
        </p>
        <div className="offer-list">
          {RADARS.map((ap, i) => {
            const sk = offerSkill(rk, i + 1);
            if (sk === null) return null; // not offered at this RK yet
            return (
              <button key={ap.code} className="offer-card" onClick={() => startRadar(i, false)}>
                <span className="offer-code">{ap.code}</span>
                <span className="offer-main">
                  <span className="offer-name">{ap.name}</span>
                  <span className="offer-sub">
                    {SKILL_NAMES[sk - 1]} shift {SHIFT_HOURS[sk - 1]}h · GS {gsOfRk(rk)} · ${salaryMoOfRk(rk).toLocaleString()}/mo
                  </span>
                </span>
                <span className="offer-go">FLY →</span>
              </button>
            );
          })}
        </div>
        <div className="btn-row">
          <button className="btn" onClick={() => { closeWin('offers'); setPhase('options'); openWin('options', centerPos(360, 320)); }}>← BACK</button>
        </div>
      </Win>

      {/* ---------- RADAR HUD: TRAFFIC ---------- */}
      <Win title="✈ TRAFFIC" state={wins.aircraft} width={290}
        onFocus={() => focusWin('aircraft')} onClose={() => closeWin('aircraft')}
        onMove={(x, y) => setWin('aircraft', { x, y })}>
        {hud && hud.aircraft.length > 0 ? (
          <div className="ac-list">
            {hud.aircraft.map((a) => (
              <button
                key={a.id}
                className={`ac-row ${a.id === hud.selectedId ? 'on' : ''}`}
                onClick={cmd((r) => r.select(a))}
              >
                <span className="ac-cs">{a.callsign}</span>
                <span className="ac-type">{a.type}</span>
                <span className="ac-alt">{Math.round(a.alt)}ft</span>
                <span className="ac-hd">{String(Math.round(a.hd)).padStart(3, '0')}°</span>
                <span className="ac-dest">{a.destIsAirport ? RADARS[airportIdx].code : 'EXIT'} · {acState(a)}</span>
              </button>
            ))}
          </div>
        ) : (
          <p className="blurb">No traffic on scope… yet.</p>
        )}
        <p className="hint">Click a row — or click the plane on the radar.</p>
      </Win>

      {/* ---------- RADAR HUD: CONTROL ---------- */}
      <Win title="🧭 CONTROL" state={wins.control} width={294}
        onFocus={() => focusWin('control')} onClose={() => closeWin('control')}
        onMove={(x, y) => setWin('control', { x, y })}>
        {hud?.demo ? (
          <div>
            <p className="blurb">Demo flight — the autopilot is flying the scope.</p>
            <div className="btn-row">
              <button className="btn primary" onClick={exitDemo}>EXIT DEMO</button>
              <button className="btn" onClick={() => startRadar(airportIdx, false)}>FLY IT MYSELF</button>
            </div>
          </div>
        ) : sel ? (
          <div>
            <div className="ctl-head">
              <span className="ctl-cs">{sel.callsign}</span>
              <span className="ctl-sub">
                {sel.type} · SPD {TYPE_KTS[sel.type] ?? 0} kt · DIST {Math.round(Math.hypot((RADARS[airportIdx].airport.x - sel.x) / 16, (RADARS[airportIdx].airport.y - sel.y) / 8))} NM
                <br />
                HDG {String(Math.round(sel.hd)).padStart(3, '0')}° → {String(Math.round(sel.cmdHd ?? sel.hd)).padStart(3, '0')}°
                · ALT {Math.round(sel.alt)}ft → {Math.round(sel.cmdAlt ?? sel.alt)}ft
                <br />STATE: {acState(sel)}
              </span>
            </div>
            <div className="ctl-label">HEADING</div>
            <div className="btn-row tight">
              <button className="btn" onClick={cmd((r) => r.turnSelected(-45))}>◀ 45°</button>
              {[0, 45, 90, 135, 180, 225, 270, 315].map((d) => (
                <button key={d} className="btn small" onClick={cmd((r) => r.setHeadingSelected(d))}>{d}°</button>
              ))}
              <button className="btn" onClick={cmd((r) => r.turnSelected(45))}>45° ▶</button>
            </div>
            <div className="ctl-label">ALTITUDE</div>
            <div className="btn-row tight">
              <button className="btn" onClick={cmd((r) => r.altitudeSelected(-500))}>▼ 500</button>
              {[1000, 2000, 3000, 4000, 6000, 8000].map((ft) => (
                <button key={ft} className="btn small" onClick={cmd((r) => r.setAltitudeSelected(ft))}>{ft / 1000}k</button>
              ))}
              <button className="btn" onClick={cmd((r) => r.altitudeSelected(500))}>▲ 500</button>
            </div>
            <div className="btn-row">
              <button className="btn" onClick={cmd((r) => r.fireSelected())}>📻 TRANSMIT</button>
              <button className="btn primary" disabled={!sel.destIsAirport} onClick={cmd((r) => r.landSelected())}>🛬 LAND</button>
              <button className="btn" disabled={!sel.destIsAirport} onClick={cmd((r) => r.holdSelected())}>🌀 HOLD (H)</button>
              <button className="btn" onClick={cmd((r) => r.exitSelected())}>EXIT SECTOR →</button>
            </div>
          </div>
        ) : (
          <p className="blurb">No aircraft selected. Click a plane on the radar or pick one from the Traffic window.</p>
        )}
      </Win>

      {/* ---------- RADAR HUD: STATUS ---------- */}
      <Win title="📊 STATUS" state={wins.status} width={294}
        onFocus={() => focusWin('status')} onClose={() => closeWin('status')}
        onMove={(x, y) => setWin('status', { x, y })}>
        <div className="status-grid">
          <div><span className="k">AIRPORT</span><span className="v">{RADARS[airportIdx].name} ({RADARS[airportIdx].code})</span></div>
          <div><span className="k">RANK</span><span className="v">RK {rk} · GS {gsOfRk(rk)} · {SKILL_NAMES[shiftSkill - 1]}</span></div>
          <div><span className="k">CLOCK</span><span className="v mono big">{hud?.clock ?? '--:--:--'}</span></div>
          <div><span className="k">LANDED</span><span className="v good">{hud?.landings ?? 0}</span></div>
          <div><span className="k">CRASHES</span><span className="v bad">{hud?.crashes ?? 0}</span></div>
          <div><span className="k">CONFLICTS</span><span className="v">{(hud?.conflictMin ?? 0).toFixed(1)} min</span></div>
        </div>
        <div className="btn-row">
          <button className="btn" onClick={cmd((r) => { r.paused = !r.paused; })}>{hud?.paused ? '▶ RESUME' : '⏸ PAUSE (F1)'}</button>
          {hud?.turbo && <span className="v mono big">⏩ TURBO</span>}
        </div>
        {hud?.msg && <div className="status-msg">📻 {hud.msg}</div>}
      </Win>

      {/* ---------- EVALUATION ---------- */}
      <Win title="EVALUATION" state={wins.eval} width={360}
        onFocus={() => focusWin('eval')} onMove={(x, y) => setWin('eval', { x, y })}>
        {evalData && (
          <div>
            <div className="eval-verdict">{evalData.verdict}</div>
            <div className="status-grid">
              <div><span className="k">AIRPORT</span><span className="v">{evalData.airportName}</span></div>
              <div><span className="k">LANDED</span><span className="v good">{evalData.landings}</span></div>
              <div><span className="k">CRASHES</span><span className="v bad">{evalData.crashes}</span></div>
              <div><span className="k">CONFLICTS</span><span className="v">{evalData.conflictMin.toFixed(1)} min</span></div>
              <div><span className="k">DELAYS</span><span className="v">{Math.floor(evalData.delayMin)} min</span></div>
              <div><span className="k">SALARY</span><span className="v mono big">${evalData.earned.toLocaleString()}</span></div>
            </div>
            <div className="btn-row">
              <button className="btn primary" onClick={() => startRadar(airportIdx, false)}>NEXT SHIFT</button>
              <button className="btn" onClick={() => { closeWin('eval'); goOffers(); }}>JOB OFFERS</button>
              <button className="btn" onClick={backToTitle}>TITLE</button>
            </div>
          </div>
        )}
      </Win>

      {/* ---------- TOOLBAR (radar phase) ---------- */}
      {phase === 'radar' && (
        <div className="toolbar">
          <button className="tool-btn" onClick={() => (wins.aircraft.open ? closeWin('aircraft') : openWin('aircraft'))}>✈ Traffic</button>
          <button className="tool-btn" onClick={() => (wins.control.open ? closeWin('control') : openWin('control'))}>🧭 Control</button>
          <button className="tool-btn" onClick={() => (wins.status.open ? closeWin('status') : openWin('status'))}>📊 Status</button>
          {radar && !radar.demo && (
            <>
              <button
                className="tool-btn"
                onClick={cmd((r) => { r.paused = !r.paused; })}
              >
                {hud?.paused ? '▶ Resume' : '⏸ Pause'}
              </button>
              <button className="tool-btn danger" onClick={endShift}>⏏ End Shift</button>
            </>
          )}
          {radar?.demo && (
            <button className="tool-btn danger" onClick={exitDemo}>⏏ Exit Demo</button>
          )}
        </div>
      )}
    </div>
  );
}
