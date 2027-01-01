// Career persistence (localStorage): RK + MN survive a reload (port adaptation;
// the original keeps the career in memory only).

// ---- career persistence (localStorage): RK + MN survive a reload ----
const CAREER_KEY = 'ka-career-v1';
export interface SavedCareer { rk: number; mn: number; active: boolean }
function loadCareer(): SavedCareer {
  try {
    const j = JSON.parse(localStorage.getItem(CAREER_KEY) || '');
    const rk = Math.max(1, Math.min(7, Math.round(j?.rk) || 1));
    const mn = Math.max(0, Math.floor(j?.mn) || 0);
    return { rk, mn, active: !!j?.active };
  } catch { return { rk: 1, mn: 0, active: false }; }
}
export function saveCareer(rk: number, mn: number, active: boolean) {
  try { localStorage.setItem(CAREER_KEY, JSON.stringify({ rk, mn, active })); } catch { /* private mode */ }
}
let savedCareerCache: SavedCareer | null = null;
export function savedCareer(): SavedCareer {
  if (!savedCareerCache) savedCareerCache = loadCareer();
  return savedCareerCache;
}



