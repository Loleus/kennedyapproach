import { SID_PROFILE_OPTIONS, type CrtColorMode, type CrtPalette, type SidProfile } from '../port/crt';
import type { Language } from '../i18n';

// Audio/graphics settings (persisted in localStorage) — loco names/defaults.

export interface Settings {
  muted: boolean; volume: number;
  uiSounds: boolean; radioSounds: boolean; gameSounds: boolean;
  // CRT raster shader (Locomotion settings, same names/defaults)
  crtEnabled: boolean; crtAntialiasing: boolean; crtRasterWidth: number; crtIntensity: number;
  crtColorMode: CrtColorMode; crtPalette: CrtPalette;
  sidProfile: SidProfile;
  language: Language;
}
export const SETTINGS_KEY = 'kennedy-approach-settings';
export const DEFAULT_SETTINGS: Settings = {
  muted: false, volume: 1,
  uiSounds: true, radioSounds: true, gameSounds: true,
  crtEnabled: true, crtAntialiasing: false, crtRasterWidth: 1.4, crtIntensity: 0.75,
  crtColorMode: 'color', crtPalette: 'current',
  sidProfile: '6581-r2',
  language: 'pl',
};

export function loadSettings(): Settings {
  try {
    const raw = localStorage.getItem(SETTINGS_KEY);
    if (!raw) return DEFAULT_SETTINGS;
    const j = JSON.parse(raw) as Partial<Settings>;
    return {
      muted: typeof j.muted === 'boolean' ? j.muted : DEFAULT_SETTINGS.muted,
      volume: typeof j.volume === 'number' ? Math.max(0, Math.min(1, j.volume)) : DEFAULT_SETTINGS.volume,
      uiSounds: typeof j.uiSounds === 'boolean' ? j.uiSounds : DEFAULT_SETTINGS.uiSounds,
      radioSounds: typeof j.radioSounds === 'boolean' ? j.radioSounds : DEFAULT_SETTINGS.radioSounds,
      gameSounds: typeof j.gameSounds === 'boolean' ? j.gameSounds : DEFAULT_SETTINGS.gameSounds,
      crtEnabled: typeof j.crtEnabled === 'boolean' ? j.crtEnabled : DEFAULT_SETTINGS.crtEnabled,
      crtAntialiasing: typeof j.crtAntialiasing === 'boolean' ? j.crtAntialiasing : DEFAULT_SETTINGS.crtAntialiasing,
      crtRasterWidth: typeof j.crtRasterWidth === 'number' ? Math.max(0.5, Math.min(2.5, j.crtRasterWidth)) : DEFAULT_SETTINGS.crtRasterWidth,
      crtIntensity: typeof j.crtIntensity === 'number' ? Math.max(0, Math.min(1, j.crtIntensity)) : DEFAULT_SETTINGS.crtIntensity,
      crtColorMode: (j.crtColorMode === 'bw' || j.crtColorMode === 'mono' || j.crtColorMode === 'color')
        ? j.crtColorMode : DEFAULT_SETTINGS.crtColorMode,
      crtPalette: (j.crtPalette === 'pepto' || j.crtPalette === 'colodore' || j.crtPalette === 'vice' || j.crtPalette === 'current')
        ? j.crtPalette : DEFAULT_SETTINGS.crtPalette,
      sidProfile: SID_PROFILE_OPTIONS.some((o) => o.id === j.sidProfile)
        ? (j.sidProfile as SidProfile) : DEFAULT_SETTINGS.sidProfile,
      language: j.language === 'en' ? 'en' : 'pl',
    };
  } catch {
    return DEFAULT_SETTINGS;
  }
}

