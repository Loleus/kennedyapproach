import { useLayoutEffect, useRef, useState } from 'react';
import { CrtRenderer } from '../port/crt';
import { renderFrame, W, H, type VicRegs } from '../port/vic';
import { INTRO_SRC } from './useMenuFlow';
import type { Phase } from './useMenuFlow';
import type { Settings } from './settings';

export function useIntroPaint({ phase, introUnderlay, introStep, introUnderlayModeRef, introImgsRef, titleFrame, settings }: {
  phase: Phase;
  introUnderlay: boolean;
  introStep: number;
  introUnderlayModeRef: React.MutableRefObject<'img' | 'frame'>;
  introImgsRef: React.MutableRefObject<HTMLImageElement[]>;
  titleFrame: { mem: Uint8Array; color: Uint8Array; regs: VicRegs };
  settings: Settings;
}) {
  const introCanvasRef = useRef<HTMLCanvasElement>(null);
  const introGlCanvasRef = useRef<HTMLCanvasElement>(null);
  const introCrtRef = useRef<CrtRenderer | null>(null);
  const introOffRef = useRef<HTMLCanvasElement | null>(null);
  const introImgDataRef = useRef<ImageData | null>(null);
  const [introGlOk, setIntroGlOk] = useState(false);

  useLayoutEffect(() => {
    const gl = introGlCanvasRef.current;
    if (gl && !introCrtRef.current) {
      introCrtRef.current = new CrtRenderer(gl);
      setIntroGlOk(introCrtRef.current.available);
    }
    return () => { introCrtRef.current?.dispose(); introCrtRef.current = null; };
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

  return { introCanvasRef, introGlCanvasRef, introGlOk };
}
