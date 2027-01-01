import './app/bootLoad'; // loader asset counting starts at module init
import { createRoot } from 'react-dom/client';
import App from './App';
import { BUILD_ID } from './game/build';
import './pwa/register';
import { platform } from './platform';

// Reveal the loader credit only after its local face is ready, before asset
// preloads begin; the boot cover stays up until the app completes preloading
// (the Locomotion loader pattern).
let creditRevealed = false;
const revealLoaderCredit = () => {
  if (creditRevealed) return;
  creditRevealed = true;
  document.documentElement.dataset.lukamiShown = '1';
  const credits = document.getElementById('credits');
  if (credits) credits.style.visibility = 'visible';
  // loader appearance order: SVG animation (always) -> logo -> bar last
  const bar = document.getElementById('loadbar');
  if (bar) window.setTimeout(() => { bar.style.visibility = 'visible'; }, 250);
  window.dispatchEvent(new Event('lukami-shown'));
};
void document.fonts.load('1em Yarin', '©2026 LUKAMI').then(revealLoaderCredit, revealLoaderCredit);
window.setTimeout(revealLoaderCredit, 1200);

// portal SDKs (Poki/CrazyGames/Yandex) init here; on PWA/dev builds the
// adapter is `none` and this resolves immediately with no network
platform.init().catch(() => {});

// BOOT SELF-HEAL: fetch the server's build identity (no-store = always
// fresh). A mismatch means THIS TAB runs a stale bundle — force ONE reload;
// the sessionStorage flag guards against reload loops.
fetch('build.json?nocache=' + Date.now(), { cache: 'no-store' })
  .then((r) => (r.ok ? r.json() : null))
  .then((j: { v?: string } | null) => {
    if (!j || !j.v || j.v === BUILD_ID) return;
    if (sessionStorage.getItem('ka-heal') === j.v) return;
    sessionStorage.setItem('ka-heal', j.v);
    location.reload();
  })
  .catch(() => {});

const root = document.getElementById('root');
if (!root) throw new Error('missing #root');
createRoot(root).render(<App />);
