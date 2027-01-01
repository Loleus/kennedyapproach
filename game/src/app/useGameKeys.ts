import { useEffect } from 'react';
import { sid } from '../audio/sid';
import type { KennedyRadar, ReplayEvent } from '../port/sim';
import { offerRange, type EvalScreenData } from '../port/menus';
import type { Phase, MenuView } from './useMenuFlow';
import type { MutableRefObject, Dispatch, SetStateAction } from 'react';

export function useGameKeys({ radarRef, phaseRef, fileRef, pollHud, exitTitle, skipIntroTransition, toggleMute,
  evalData, evalSel, setEvalSel, evalActivate, menuView, switchMenuView, offerSel, setOfferSel, skillDigit, setSkillDigit,
  startShift, startFromMenu, introUnderlayRef, careerActiveRef, rkRef, exitDemoRef, endShiftRef }: {
  radarRef: React.MutableRefObject<KennedyRadar | null>;
  phaseRef: React.MutableRefObject<Phase>;
  fileRef: React.RefObject<HTMLInputElement>;
  pollHud: () => void;
  exitTitle: () => void;
  toggleMute: () => void;
  evalData: EvalScreenData | null;
  evalSel: number;
  evalActivate: (idx: number) => void;
  menuView: MenuView;
  offerSel: number;
  skillDigit: number;
  startShift: (idx: number, opts?: { demo?: boolean; replaySkill?: number; replayEvents?: ReplayEvent[]; seedByte?: number }) => void;
  startFromMenu: (ap1: number) => void;
  introUnderlayRef: React.MutableRefObject<boolean>;
  skipIntroTransition: () => void;
  switchMenuView: (v: MenuView) => void;
  setEvalSel: Dispatch<SetStateAction<number>>;
  setOfferSel: Dispatch<SetStateAction<number>>;
  setSkillDigit: Dispatch<SetStateAction<number>>;
  careerActiveRef: MutableRefObject<boolean>;
  rkRef: MutableRefObject<number>;
  exitDemoRef: MutableRefObject<() => void>;
  endShiftRef: MutableRefObject<(completed?: boolean) => void>;
}) {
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
}
