import { useEffect, useLayoutEffect, useRef } from 'react';
import { RADARS } from '../port/assets';
import { KennedyRadar } from '../port/sim';
import { renderFrame, W, H } from '../port/vic';
import { CrtRenderer, crtFallbackFilter } from '../port/crt';
import type { Settings } from '../app/settings';

// Locomotion MenuBoard: the selected airport's board is built and rendered
// ONCE behind the menu card (never stepped — the game has not started
// until START), fit like the game screen and centered.
export function MenuBoard({ airportIdx, skill, seedByte, wallpaperVisible, boardVisible, active, crtEnabled, crtPalette, crtAntialiasing, crtColorMode, crtRasterWidth, crtIntensity }: {
  airportIdx: number; skill: number; seedByte: number; wallpaperVisible: boolean; boardVisible: boolean; active: boolean;
  crtEnabled: boolean; crtPalette: Settings['crtPalette']; crtAntialiasing: boolean;
  crtColorMode: Settings['crtColorMode']; crtRasterWidth: number; crtIntensity: number;
}) {
  const ref = useRef<HTMLCanvasElement>(null);
  const glRef = useRef<HTMLCanvasElement>(null);
  const crtInst = useRef<CrtRenderer | null>(null);
  const offBoard = useRef<HTMLCanvasElement | null>(null);
  const drawRef = useRef<(() => void) | null>(null);
  const crtOptsRef = useRef({ crtEnabled, crtPalette, crtAntialiasing, crtColorMode, crtRasterWidth, crtIntensity });
  crtOptsRef.current = { crtEnabled, crtPalette, crtAntialiasing, crtColorMode, crtRasterWidth, crtIntensity };
  // Build the prerender ONCE per airport/skill. The component stays
  // mounted across menu entries (display:none off-phase) — remounting
  // per entry re-created the engine and recompiled the CRT shader,
  // which showed as hangs/black flashes (loco caches its rasters).
  // Layout effect like loco's MenuBoard: the (re)draw lands before paint.
  useLayoutEffect(() => {
    const canvas = ref.current;
    if (!canvas) return;
    const gl = glRef.current;
    if (gl && !crtInst.current) crtInst.current = new CrtRenderer(gl);
    const r = new KennedyRadar(RADARS[airportIdx], skill, false, seedByte);
    r.prepareFrame(); // stamp labels/bar once; never stepped
    const off = document.createElement('canvas'); off.width = W; off.height = H;
    const octx = off.getContext('2d'); if (!octx) return;
    const oimg = octx.createImageData(W, H);
    renderFrame(r.work, r.color, r.regs, r.sprites(), oimg.data);
    octx.putImageData(oimg, 0, 0);
    offBoard.current = off;
    const draw = () => {
      const vp = canvas.closest('.menuBoardViewport'); if (!vp || vp.clientWidth < 1) return;
      const o = crtOptsRef.current;
      const scale = Math.max(1, Math.min(vp.clientWidth / W, vp.clientHeight / H, 6));
      const nw = Math.round(W * scale), nh = Math.round(H * scale);
      if (canvas.width !== nw || canvas.height !== nh) { canvas.width = nw; canvas.height = nh; }
      const ctx = canvas.getContext('2d'); if (!ctx) return;
      ctx.imageSmoothingEnabled = false;
      ctx.drawImage(off, 0, 0, canvas.width, canvas.height);
      // same CRT pass as the game stage (loco MenuBoard crt prop)
      const crt = crtInst.current;
      const master = o.crtEnabled || o.crtPalette !== 'current';
      const crtActive = o.crtEnabled && (o.crtIntensity > 0.005 || o.crtColorMode !== 'color');
      const paletteActive = o.crtPalette !== 'current' && o.crtColorMode === 'color';
      if (crt && gl && crt.available && master && (crtActive || paletteActive)) {
        gl.style.display = 'block';
        crt.draw(off, {
          enabled: o.crtEnabled || o.crtPalette !== 'current',
          effectsEnabled: o.crtEnabled,
          antialiasing: o.crtAntialiasing,
          colorMode: o.crtColorMode,
          palette: o.crtPalette,
          rasterWidth: o.crtRasterWidth,
          intensity: o.crtIntensity,
          c64PixelSize: scale,
        });
      } else {
        if (gl) gl.style.display = 'none';
        canvas.style.filter = crt?.available ? '' : crtFallbackFilter(master, o.crtColorMode);
      }
    };
    drawRef.current = draw;
    draw();
    let raf1 = 0, raf2 = 0;
    const onResize = () => {
      cancelAnimationFrame(raf1); cancelAnimationFrame(raf2);
      raf1 = requestAnimationFrame(() => { raf2 = requestAnimationFrame(() => drawRef.current?.()); });
    };
    window.addEventListener('resize', onResize);
    document.addEventListener('fullscreenchange', onResize);
    return () => {
      cancelAnimationFrame(raf1); cancelAnimationFrame(raf2);
      window.removeEventListener('resize', onResize); document.removeEventListener('fullscreenchange', onResize);
    };
  }, [airportIdx, skill, seedByte]);
  // Redraw (no rebuild) when the menu becomes active or CRT settings
  // change — but only while the surface is actually shown: at
  // eval/pause curtain entry the surface is visibility:hidden, and
  // redrawing it synchronously hitched the slide start
  useLayoutEffect(() => {
    if (active && boardVisible) drawRef.current?.();
  }, [active, boardVisible, crtEnabled, crtPalette, crtAntialiasing, crtColorMode, crtRasterWidth, crtIntensity]);
  // release the WebGL context on unmount (no context leak on remount/HMR)
  useEffect(() => () => { crtInst.current?.dispose(); crtInst.current = null; }, []);
  return (
    <div className={`menuBoardViewport${active ? '' : ' ka-boardoff'}${boardVisible ? '' : ' menuBoardInactive'} menuBoardWallpaper${wallpaperVisible ? ' menuBoardWallpaperVisible' : ''}`}>
      <div className="menuBoardSurface">
        <canvas ref={ref} className="menuBoard" aria-hidden="true" />
        <canvas ref={glRef} className="ka-crt-gl" aria-hidden="true" />
      </div>
    </div>
  );
}

