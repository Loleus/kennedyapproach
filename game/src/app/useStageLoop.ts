import { useEffect } from 'react';
import { CrtRenderer } from '../port/crt';
import type { KennedyRadar } from '../port/sim';
import { renderFrame, W, H, type VicRegs } from '../port/vic';
import type { Settings } from './settings';
import { INTRO_SRC, INTRO_STEP_MS, type Phase } from './useMenuFlow';

// Duplicate-rAF-loop guard (module token): if an HMR remount ever
// leaves a second animation loop alive, both loops feed
// KennedyRadar.update() and the game clock runs at 2x.  Each loop
// captures its token and self-terminates when superseded.
let radarLoopToken: object | null = null;

export function useStageLoop({ canvasRef, offRef, imgRef, crtRef, glCanvasRef, radarRef, phaseRef,
  settingsRef, screenwrapRef, stageReadyRef, setStageGate, titleFrame, presentFrame, setGlOk,
  exitTitle, exitDemoRef, endShiftRef, introStartRef, introStepRef, setIntroStep }: {
  canvasRef: React.RefObject<HTMLCanvasElement>;
  offRef: React.MutableRefObject<HTMLCanvasElement | null>;
  imgRef: React.MutableRefObject<ImageData | null>;
  crtRef: React.MutableRefObject<CrtRenderer | null>;
  glCanvasRef: React.MutableRefObject<HTMLCanvasElement | null>;
  radarRef: React.MutableRefObject<KennedyRadar | null>;
  phaseRef: React.MutableRefObject<Phase>;
  settingsRef: React.MutableRefObject<Settings>;
  screenwrapRef: React.RefObject<HTMLDivElement>;
  stageReadyRef: React.MutableRefObject<boolean>;
  setStageGate: (v: boolean) => void;
  titleFrame: { mem: Uint8Array; color: Uint8Array; regs: VicRegs };
  presentFrame: () => void;
  setGlOk: (v: boolean) => void;
  exitTitle: () => void;
  exitDemoRef: React.MutableRefObject<() => void>;
  endShiftRef: React.MutableRefObject<(completed?: boolean) => void>;
  introStartRef: React.MutableRefObject<number>;
  introStepRef: React.MutableRefObject<number>;
  setIntroStep: (v: number) => void;
}) {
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
    return () => { if (radarLoopToken === token) radarLoopToken = null; cancelAnimationFrame(raf); crt.dispose(); crtRef.current = null; glCanvasRef.current = null; glCanvas.remove(); };
  }, [titleFrame, presentFrame]);
}
