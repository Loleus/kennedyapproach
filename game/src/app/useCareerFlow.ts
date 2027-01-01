import { useCallback } from 'react';
import type { Dispatch, MutableRefObject, SetStateAction } from 'react';
import { sid } from '../audio/sid';
import { RADARS } from '../port/assets';
import { KennedyRadar, type ReplayEvent } from '../port/sim';
import { offerRange, offerSkill, salaryMoOfRk, type EvalScreenData } from '../port/menus';
import { saveCareer } from './career';
import type { Phase, MenuView } from './useMenuFlow';

export interface HudSnap { paused: boolean; demo: boolean; turbo: boolean }
export interface ShiftMeta { airportIdx: number; skill: number; rk: number; seedByte?: number }
export interface SavedShift extends ShiftMeta { events: ReplayEvent[] }

// Career flow (6.PRG): enterMenu/startShift/startFromMenu/exitDemo/
// togglePause/endShift/saveReplay/evalActivate — moved verbatim; all
// state lives in App and arrives via params.
export function useCareerFlow(p: {
  radarRef: MutableRefObject<KennedyRadar | null>;
  rkRef: MutableRefObject<number>;
  careerRef: MutableRefObject<number>;
  careerActiveRef: MutableRefObject<boolean>;
  shiftMetaRef: MutableRefObject<ShiftMeta>;
  lastShiftRef: MutableRefObject<SavedShift | null>;
  isReplayRef: MutableRefObject<boolean>;
  replayFromFileRef: MutableRefObject<boolean>;
  exitDemoRef: MutableRefObject<() => void>;
  endShiftRef: MutableRefObject<(completed?: boolean) => void>;
  setRk: Dispatch<SetStateAction<number>>; setCareerTotal: Dispatch<SetStateAction<number>>;
  setCareerActive: Dispatch<SetStateAction<boolean>>;
  skillDigit: number; setSkillDigit: Dispatch<SetStateAction<number>>; setOfferSel: Dispatch<SetStateAction<number>>; setMenuView: Dispatch<SetStateAction<MenuView>>;
  evalData: EvalScreenData | null; setEvalData: Dispatch<SetStateAction<EvalScreenData | null>>; setEvalSel: Dispatch<SetStateAction<number>>;
  setHud: Dispatch<SetStateAction<HudSnap | null>>;
  setPhase: (phase: Phase) => void;
  setStageGate: (v: boolean) => void;
  previewSeed: number;
  pollHud: () => void;
  menuTransition: (action: () => void, opts?: { swap?: boolean; closeWallpaper?: boolean; revealBoard?: boolean }) => void;
}) {
  const { radarRef,
    rkRef, careerRef, careerActiveRef, shiftMetaRef, lastShiftRef, isReplayRef,
    replayFromFileRef, exitDemoRef, endShiftRef, setRk, setCareerTotal,
    setCareerActive, setStageGate, skillDigit, setSkillDigit, setOfferSel, setMenuView,
    evalData, setEvalData, setEvalSel, setHud, setPhase, previewSeed,
    pollHud, menuTransition } = p;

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
    if (!completed) {
      // STOP/Esc abandon: straight back to the menu — the evaluation
      // modal is only for a completed shift (user order, 2026-12-28).
      // No settlement: l600 runs once, when the shift clock expires.
      radarRef.current = null;
      setHud(null);
      enterMenu('keep');
      return;
    }
    // l982: CF=INT((C2+29)/30), FP=INT((V20+29)/30)
    const st = r.stats;
    const c2 = Math.round(st.conflictSec);
    const cf = Math.floor((c2 + 29) / 30);
    const fp = Math.floor((st.delayRaw + 29) / 30); // l982: FP=INT((V20+29)/30), V20 = SV$28 raw counter
    const slMo = salaryMoOfRk(shiftMetaRef.current.rk);
    // l600 runs ONCE, when the shift clock expires (completed=true
    // only reaches here; the STOP/Esc abandon returned above — no
    // salary, no fired verdict, no promotion).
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
    saveCareer(newRk, mn, true);
    setEvalData({
      crashes: st.crashes, badExits: st.badExits, emergExits: st.emergExits,
      conflictMinInt: cf, delayMinInt: fp,
      completions: st.completions, emergLandings: st.emergLandings,
      fired, promotedToRk, rk: shiftMetaRef.current.rk,
      salaryMo: slMo, bonus, careerTotal: mn,
      continueCareer: !fired, selected: 1, abandoned: false,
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
  return { enterMenu, startShift, startFromMenu, exitDemo, togglePause, restartShift, endShift, saveReplay, evalActivate };
}
