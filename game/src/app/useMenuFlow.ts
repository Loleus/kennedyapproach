import { useCallback, useEffect, useRef, useState } from 'react';
import { platform } from '../platform';

export type Phase = 'menu' | 'radar' | 'eval' | 'title';
export type MenuView = 'main' | 'audio' | 'graphics' | 'rules';

// INTRO intro (locomotion C64IntroPlayer behaviour): only the last
// two screens — the preloaded colour title card, then the live
// TITLE_PIC frame; any click / Esc / Space returns to the menu.
export const INTRO_SRC = [`${import.meta.env.BASE_URL}intro/title_v2.png`];
export const INTRO_STEP_MS = 3000;

export function randomSeedByte(): number {
  return window.crypto?.getRandomValues(new Uint8Array(1))?.[0] ?? Math.floor(Math.random() * 256);
}

// Menu <-> game exchange flow (Locomotion build 50i240, copied 1:1):
// menu motion (je/B, Pc=500/Fc=480), stage gate, TITLE underlay
// state/timing, INTRO preload+begin/skip/exit, boot loader reveal.
// Rendering of the intro picture itself lives in useIntroPaint below.
export function useMenuFlow({ phase, setPhase }: { phase: Phase; setPhase: (p: Phase) => void }) {
  const introImgsRef = useRef<HTMLImageElement[]>([]);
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
  useEffect(() => () => { // loco mount cleanup (+ underlay timer: must not fire into a dead tree)
    cancelMotionRafs();
    if (motionTimer.current !== null) window.clearTimeout(motionTimer.current);
    if (swapTimer.current !== null) window.clearTimeout(swapTimer.current);
    if (boardTimer.current !== null) window.clearTimeout(boardTimer.current);
  }, [cancelMotionRafs]);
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
  // INTRO button: render the first intro picture into the underlay
  // BEFORE the menu exit starts (loco preloads its intro phases
  // before mounting the player), then closeWallpaper into startIntro
  const beginIntro = useCallback(() => {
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
  }, [preloadIntro, menuTransition]);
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
    let targetPct = 0, shownPct = 0, doneUnits = 0, totalUnits = 0, rafId = 0, creepKilled = false;
    let revealed = false, creditShown = false, creditShownAt = 0, revealTimer = 0;
    let bootHideTimer = 0;
    const hideBootDom = () => {
      document.documentElement.classList.remove('ka-bootentry');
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
        if (!live) return;
        // The menu rides in OVER the loader window (user order):
        // #boot stays up as the backdrop (the game stage sits under
        // it and is never visible during the entry), .wwrap is
        // raised above #boot for the slide only (html.ka-bootentry)
        // and the board surface stays hidden until the wallpaper
        // has covered it. #boot hides once the slide completes
        // (double-rAF + 500 ms transitions + margin).
        document.documentElement.classList.add('ka-bootentry');
        setBootReady(true);
        openMenuMotion(true);
        bootHideTimer = window.setTimeout(() => { bootHideTimer = 0; hideBootDom(); }, 700);
      });
    };
    // Bar mirrors real loading: every asset (intro image, each font,
    // logo) bumps the target by its share; the displayed width eases
    // toward the target on a TIME basis, driven by both rAF and a
    // 50 ms interval (rAF alone starves in throttled contexts —
    // hidden/occluded preview frames — and froze the bar at 0%).
    // Before React takes over, a CSS creep animation (02-loading.css)
    // shows life during the bundle download; the first paintBar()
    // kills it and adopts its width so the bar never jumps backwards.
    let animFrom = 0, animTo = 0, animStart = performance.now(), animDur = 1, tickTimer = 0;
    const easeOut = (t: number) => 1 - Math.pow(1 - t, 3);
    const currentShown = (now: number) => {
      const t = Math.min(1, (now - animStart) / animDur);
      return animFrom + (animTo - animFrom) * easeOut(t);
    };
    const paintBar = () => {
      const bar = document.getElementById('loadbar-fill');
      if (!bar) return;
      if (!creepKilled) {
        creepKilled = true;
        bar.style.animation = 'none';
        const track = document.getElementById('loadbar');
        if (track && track.clientWidth) {
          const frac = parseFloat(getComputedStyle(bar).width) / track.clientWidth;
          if (Number.isFinite(frac) && frac > animFrom) {
            animFrom = animTo = Math.min(1, frac);
            animStart = performance.now(); animDur = 1;
          }
        }
      }
      shownPct = currentShown(performance.now());
      bar.style.width = `${(shownPct * 100).toFixed(1)}%`;
    };
    const retarget = () => {
      const now = performance.now();
      shownPct = currentShown(now);
      animFrom = shownPct;
      animTo = targetPct >= 1 ? 1 : Math.max(targetPct, shownPct);
      animStart = now;
      animDur = Math.max(80, 700 * Math.abs(animTo - animFrom));
    };
    const tick = () => {
      if (!live || revealed) return;
      paintBar();
      rafId = requestAnimationFrame(tick);
    };
    rafId = requestAnimationFrame(tick);
    tickTimer = window.setInterval(() => {
      if (!live || revealed) { window.clearInterval(tickTimer); return; }
      paintBar();
    }, 50);
    const applyBootPct = () => {
      paintBar();
      if (targetPct >= 1 && creditShown && !revealed && live) {
        const hold = Math.max(0, 400 - (performance.now() - creditShownAt));
        if (hold > 0) {
          if (!revealTimer) revealTimer = window.setTimeout(() => { revealTimer = 0; applyBootPct(); }, hold);
          return;
        }
        reveal();
      }
    };
    const bump = () => {
      doneUnits++;
      if (totalUnits > 0) targetPct = doneUnits / totalUnits;
      retarget();
      applyBootPct();
    };
    const startPreloads = () => {
      totalUnits = INTRO_SRC.length + 3 + 1; // intro images + fonts + logo
      void preloadIntro().then((imgs) => { introImgsRef.current = imgs; });
      for (const src of INTRO_SRC) {
        const im = new Image();
        im.onload = im.onerror = bump;
        im.src = src;
      }
      const fontLoads = [
        document.fonts.load('16px "Chelsea Market"', 'Aa'),
        document.fonts.load('16px "Chelsea Market"', 'ąćęłńóśźż'),
        document.fonts.load('1em "Yarin"', '©2026 LUKAMI'),
      ];
      for (const p of fontLoads) p.then(bump, bump);
      const logo = new Image();
      logo.onload = logo.onerror = bump;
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
      cancelAnimationFrame(rafId);
      window.clearInterval(tickTimer);
      window.removeEventListener('lukami-shown', onLoaderCreditShown);
      if (bootHideTimer) window.clearTimeout(bootHideTimer);
      if (revealTimer) window.clearTimeout(revealTimer);
      window.clearTimeout(failsafe);
    };
  }, [preloadIntro, openMenuMotion]);
  return {
    motionOpen, motionSwap, wallpaperVisible, wallpaperExiting,
    stageReady, stageReadyRef, setStageGate,
    boardHidden, setBoardHidden,
    introUnderlay, introStep, setIntroStep, previewSeed,
    introImgsRef, introStartRef, introStepRef, introUnderlayRef, introUnderlayModeRef,
    menuBusyRef, motionTimer,
    openMenuMotion, menuTransition, cancelMotionRafs, setSwap, setMotionOpen,
    bootReady, preloadIntro, beginIntro, skipIntroTransition, exitTitle,
  };
}
