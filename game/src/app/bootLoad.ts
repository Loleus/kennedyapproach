import menuBkgUrl from '../assets/menu-bkg.jpg';

// Loader progress (user order): the bar counts REAL completions —
// every webfont (Chelsea x2, Yarin, the KA charset face), the intro
// picture, the logo and the menu wallpaper map — and starts here at
// module init (imported first in main.tsx, before React mounts), so
// the bar moves while assets actually download. No fake creep and
// no CSS transition flight: the width is set per completed asset.
const TOTAL = 7; // 4 fonts + intro picture + logo + wallpaper map
let done = 0;
let shown = 0;
let resolveReady: () => void = () => {};
export const bootReady: Promise<void> = new Promise((res) => { resolveReady = res; });
const bump = () => {
  done++;
  shown = Math.max(shown, done / TOTAL);
  const bar = document.getElementById('loadbar-fill');
  if (bar) bar.style.width = `${Math.round(shown * 100)}%`;
  if (done >= TOTAL) resolveReady();
};
const loadImage = (src: string) => {
  const im = new Image();
  im.onload = im.onerror = bump;
  im.src = src;
};
loadImage(`${import.meta.env.BASE_URL}intro/title_v2.png`);
loadImage(`${import.meta.env.BASE_URL}logo-wordmark.png`);
loadImage(menuBkgUrl);
for (const p of [
  document.fonts.load('16px "Chelsea Market"', 'Aa'),
  document.fonts.load('16px "Chelsea Market"', 'ąćęłńóśźż'),
  document.fonts.load('1em "Yarin"', '©2026 LUKAMI'),
  document.fonts.load('16px "Kennedy Approach"', 'Ported by LUKAMI (c)2026'),
]) void p.then(bump, bump);
