// CRT raster shader + settings ported from Locomotion TS source
// (Loleus/LOCOMOTION: game/src/game/render/crtShader.ts +
// crtPalette.ts, defaults/presets from game/src/game/storage.ts):
// - palettes current/pepto/colodore/vice (their C64_CRT_PALETTES)
// - color modes color|bw|mono with per-mode preset defaults
//   (CRT_MODE_DEFAULTS: color aa0 rw1.4 int.75 / bw aa1 rw1.9
//   int.95 / mono aa0 rw1.0 int.45), applied on mode click
// - rasterWidth 0.5..2.5, intensity 0..1 (loco ranges/defaults)
// - fragment shader ported stage-for-stage: curvature + bezel,
//   palette remap (only when palette != current && mode == color),
//   5-tap phosphor halation, edge-aware AA taps, Gaussian scanline
//   beam locked to pitch, staggered slot mask, brightness gain,
//   vignette, then bw/mono conversion (mono green 0.18/1.0/0.28)
// - tuning constants = their CRT_SHADER_TUNING, as uniforms
// - CSS fallback (no WebGL) mirrors their updateCssFallbackStyle
//   backgrounds + applyVisibility() filter strings.

export type CrtColorMode = 'color' | 'bw' | 'mono';
export type CrtPalette = 'current' | 'pepto' | 'colodore' | 'vice';
export type SidProfile = '6581-r2' | '6581-r4' | '8580';

export interface CrtPreset { crtAntialiasing: boolean; crtRasterWidth: number; crtIntensity: number }

// storage.ts CRT_MODE_DEFAULTS (verbatim values)
export const CRT_PRESETS: Record<CrtColorMode, CrtPreset> = {
  color: { crtAntialiasing: false, crtRasterWidth: 1.4, crtIntensity: 0.75 },
  bw: { crtAntialiasing: true, crtRasterWidth: 1.9, crtIntensity: 0.95 },
  mono: { crtAntialiasing: false, crtRasterWidth: 1.0, crtIntensity: 0.45 },
};

export const CRT_COLOR_MODES: { id: CrtColorMode; label: string }[] = [
  { id: 'color', label: 'COLOR' },
  { id: 'bw', label: 'B/W' },
  { id: 'mono', label: 'GREEN' },
];

// crtPalette.ts C64_CRT_PALETTES + labels (verbatim)
export const C64_PALETTES: Record<CrtPalette, readonly number[]> = {
  current: [0x000000, 0xffffff, 0x883932, 0x73e4ee, 0xbf57bf, 0x65cd65, 0x5759e4, 0xe2e256, 0xdd8831, 0x8e592e, 0xed7b62, 0x5b5b5b, 0xaaaaaa, 0xadffad, 0x75ddff, 0xe2e2e2],
  pepto: [0x000000, 0xffffff, 0x68372b, 0x70a4b2, 0x6f3d86, 0x588d43, 0x352879, 0xb8c76f, 0x6f4f25, 0x433900, 0x9a6759, 0x444444, 0x6c6c6c, 0x9ad284, 0x6c5eb5, 0x959595],
  colodore: [0x000000, 0xffffff, 0x813338, 0x75cec8, 0x8e3c97, 0x56ac4d, 0x2e2c9b, 0xedf171, 0x8e5029, 0x553800, 0xc46c71, 0x4a4a4a, 0x7b7b7b, 0xa9ff9f, 0x706deb, 0xb2b2b2],
  vice: [0x000000, 0xffffff, 0x880000, 0xaaffee, 0xcc44cc, 0x00cc55, 0x0000aa, 0xeeee77, 0xdd8855, 0x664400, 0xff7777, 0x333333, 0x777777, 0xaaff66, 0x0088ff, 0xbbbbbb],
};

export const CRT_PALETTE_OPTIONS: { id: CrtPalette; label: string }[] = [
  { id: 'pepto', label: 'PEPTO' },
  { id: 'colodore', label: 'COLODORE' },
  { id: 'vice', label: 'ORG C64' },
  { id: 'current', label: 'BROWSER' },
];

// storage.ts sidProfile union + settings-panel labels (MOS chip model group)
export const SID_PROFILE_OPTIONS: { id: SidProfile; label: string }[] = [
  { id: '6581-r2', label: 'MOS 6581 R2' },
  { id: '6581-r4', label: 'MOS 6581 R4' },
  { id: '8580', label: 'MOS 8580' },
];

// crtShader.ts CRT_SHADER_TUNING (verbatim)
const TUNING = {
  curvature: 0.025,
  scanlineDepth: 0.90,
  beamHardness: 2.35,
  beamBloom: 0.42,
  phosphorMaskStrength: 0.30,
  halationStrength: 0.28,
  vignetteStrength: 0.28,
  brightnessGain: 0.46,
} as const;

export interface CrtDrawOpts {
  enabled: boolean;
  effectsEnabled: boolean;
  antialiasing: boolean;
  colorMode: CrtColorMode;
  palette: CrtPalette;
  rasterWidth: number;
  intensity: number;
  /** CSS px height of 1 native source pixel (loco c64PixelSize) */
  c64PixelSize: number;
  c64OriginY?: number;
}

// Exact/nearest match block against the SOURCE palette the
// texture is actually painted in: vic.ts C64_PALETTE (validated
// against VirtualC64), NOT loco's `current` palette.  Matching
// against loco's values left almost every colour outside the
// 0.002 gate — only index 2 (bordo red) remapped (user report:
// palette change altered only the burgundy).
import { C64_PALETTE } from './vic';
const SOURCE_PALETTE_MATCHES = C64_PALETTE.map((rgb, index) => {
  const component = (v: number) => (v / 255).toFixed(8);
  return `  {
    vec3 delta = color - vec3(${component(rgb[0])}, ${component(rgb[1])}, ${component(rgb[2])});
    float paletteDistance = dot(delta, delta);
    if (paletteDistance < 0.000001) return u_targetPalette[${index}];
    if (paletteDistance < bestDistance) {
      bestDistance = paletteDistance;
      mapped = u_targetPalette[${index}];
    }
  }`;
}).join('\n');

const VERT = `
attribute vec2 a_pos;
varying vec2 v_uv;
void main() {
  v_uv = a_pos * 0.5 + 0.5;
  gl_Position = vec4(a_pos, 0.0, 1.0);
}`;

const FRAG = `
precision mediump float;

uniform sampler2D u_tex;
uniform vec2 u_resolution;
uniform vec2 u_sourceResolution;
uniform float u_scanPitchPx;
uniform float u_originYPx;
uniform float u_intensity;
uniform float u_effectsEnabled;
uniform float u_colorMode;
uniform float u_antialiasing;
uniform vec2 u_aaStep;
uniform float u_curvature;
uniform float u_scanlineDepth;
uniform float u_beamHardness;
uniform float u_beamBloom;
uniform float u_maskStrength;
uniform float u_halationStrength;
uniform float u_vignetteStrength;
uniform float u_brightnessGain;
uniform vec3 u_targetPalette[16];
uniform float u_paletteEnabled;

varying vec2 v_uv;

vec3 mapC64Palette(vec3 color) {
  if (u_paletteEnabled < 0.5) return color;
  float bestDistance = 0.002;
  vec3 mapped = color;
${SOURCE_PALETTE_MATCHES}
  return mapped;
}

vec2 applyCurvature(vec2 uv, float amount) {
  vec2 centered = uv * 2.0 - 1.0;
  vec2 offset = centered.yx * centered.yx;
  centered += centered * offset * amount;
  return centered * 0.5 + 0.5;
}

void main() {
  vec2 screenUv = vec2(v_uv.x, 1.0 - v_uv.y);

  float k = clamp(u_intensity, 0.0, 1.0) * u_effectsEnabled;
  vec2 uv = applyCurvature(screenUv, u_curvature * k);

  if (uv.x < 0.0 || uv.x > 1.0 || uv.y < 0.0 || uv.y > 1.0) {
    gl_FragColor = vec4(0.01, 0.012, 0.025, 1.0);
    return;
  }

  vec2 texel = 1.0 / max(u_sourceResolution, vec2(1.0));
  float pitch = max(2.0, u_scanPitchPx);

  vec3 c0 = mapC64Palette(texture2D(u_tex, uv).rgb);
  vec3 cL1 = mapC64Palette(texture2D(u_tex, vec2(max(0.0, uv.x - texel.x * 1.25), uv.y)).rgb);
  vec3 cR1 = mapC64Palette(texture2D(u_tex, vec2(min(1.0, uv.x + texel.x * 1.25), uv.y)).rgb);
  vec3 cL2 = mapC64Palette(texture2D(u_tex, vec2(max(0.0, uv.x - texel.x * 2.60), uv.y)).rgb);
  vec3 cR2 = mapC64Palette(texture2D(u_tex, vec2(min(1.0, uv.x + texel.x * 2.60), uv.y)).rgb);
  vec3 glow = c0 * 0.44 + (cL1 + cR1) * 0.20 + (cL2 + cR2) * 0.08;
  if (u_antialiasing > 0.5) {
    vec3 a = mapC64Palette(texture2D(u_tex, clamp(uv + vec2(u_aaStep.x, u_aaStep.y), 0.0, 1.0)).rgb);
    vec3 b = mapC64Palette(texture2D(u_tex, clamp(uv + vec2(-u_aaStep.x, u_aaStep.y), 0.0, 1.0)).rgb);
    vec3 c = mapC64Palette(texture2D(u_tex, clamp(uv + vec2(u_aaStep.x, -u_aaStep.y), 0.0, 1.0)).rgb);
    vec3 d = mapC64Palette(texture2D(u_tex, clamp(uv - u_aaStep, 0.0, 1.0)).rgb);
    vec3 lo = min(c0, min(min(a, b), min(c, d)));
    vec3 hi = max(c0, max(max(a, b), max(c, d)));
    float edge = smoothstep(0.04, 0.22, max(max(hi.r - lo.r, hi.g - lo.g), hi.b - lo.b));
    vec3 smoothColor = sqrt(c0 * c0 * 0.4 + (a*a + b*b + c*c + d*d) * 0.15);
    c0 = mix(c0, smoothColor, edge);
  }
  vec3 color = mix(c0, max(c0, glow * 1.18), u_halationStrength * k);

  float luma = dot(color, vec3(0.299, 0.587, 0.114));

  float fragY = uv.y * u_resolution.y - u_originYPx;
  float dist = fract(fragY / pitch) - 0.5;

  float beamWidth = mix(u_beamHardness, u_beamHardness * (1.0 - u_beamBloom), luma);
  float beam = exp(-pow(abs(dist) * 2.0, 2.0) * beamWidth);
  float minGap = 1.0 - u_scanlineDepth * k;
  float scanline = mix(minGap, 1.0, beam);
  color *= scanline;

  float slotWidth = max(1.0, floor(pitch * 0.23 + 0.5));
  float slotHeight = slotWidth * 6.0;
  vec2 glassPx = screenUv * u_resolution;
  float group = floor(glassPx.x / (slotWidth * 3.0));
  float stagger = mod(group, 2.0) * slotHeight * 0.5;
  vec2 slot = vec2(fract(glassPx.x / slotWidth),
                   fract((glassPx.y + stagger) / slotHeight));
  float openingX = smoothstep(0.06, 0.20, slot.x)
                 * (1.0 - smoothstep(0.82, 0.98, slot.x));
  float openingY = smoothstep(0.05, 0.12, slot.y)
                 * (1.0 - smoothstep(0.84, 0.97, slot.y));
  float aperture = openingX * openingY;
  float lip = 1.0 - 0.20 * smoothstep(0.62, 0.90, slot.y);
  float triad = mod(floor(glassPx.x / slotWidth), 3.0);
  float mDark = 1.0 - u_maskStrength * k;
  float mHi = 1.0 + (u_maskStrength * 0.45) * k;
  vec3 mask = (triad < 0.5)
    ? vec3(mHi, mDark, mDark)
    : ((triad < 1.5) ? vec3(mDark, mHi, mDark) : vec3(mDark, mDark, mHi));
  color *= mask * mix(1.0, 0.42 + 0.58 * aperture * lip, u_maskStrength * k);

  color *= (1.0 + u_brightnessGain * k);

  vec2 vigUv = uv * (1.0 - uv.yx);
  float vig = clamp(pow(vigUv.x * vigUv.y * 16.0, 0.24), 0.0, 1.0);
  color *= mix(1.0, vig, u_vignetteStrength * k);

  if (u_colorMode > 0.5) {
    float luminance = dot(clamp(color, 0.0, 1.0), vec3(0.299, 0.587, 0.114));
    color = luminance * ((u_colorMode > 1.5) ? vec3(0.18, 1.0, 0.28) : vec3(1.0));
  }
  gl_FragColor = vec4(clamp(color, 0.0, 1.0), 1.0);
}`;

function compile(gl: WebGLRenderingContext, type: number, src: string): WebGLShader | null {
  const sh = gl.createShader(type);
  if (!sh) return null;
  gl.shaderSource(sh, src);
  gl.compileShader(sh);
  if (!gl.getShaderParameter(sh, gl.COMPILE_STATUS)) { gl.deleteShader(sh); return null; }
  return sh;
}

export function paletteUniformData(palette: readonly number[]): Float32Array {
  return new Float32Array(palette.flatMap((color) => [
    ((color >>> 16) & 0xff) / 255,
    ((color >>> 8) & 0xff) / 255,
    (color & 0xff) / 255,
  ]));
}

export class CrtRenderer {
  available = false;
  private gl: WebGLRenderingContext | null = null;
  private tex: WebGLTexture | null = null;
  private prog: WebGLProgram | null = null;
  private uni: Record<string, WebGLUniformLocation | null> = {};
  private lastSrcW = 0;
  private lastSrcH = 0;

  constructor(canvas: HTMLCanvasElement) {
    const gl = canvas.getContext('webgl', { antialias: false, depth: false, stencil: false }) as WebGLRenderingContext | null;
    if (!gl) return;
    const vs = compile(gl, gl.VERTEX_SHADER, VERT);
    const fs = compile(gl, gl.FRAGMENT_SHADER, FRAG);
    if (!vs || !fs) return;
    const prog = gl.createProgram();
    if (!prog) return;
    gl.attachShader(prog, vs);
    gl.attachShader(prog, fs);
    gl.linkProgram(prog);
    if (!gl.getProgramParameter(prog, gl.LINK_STATUS)) return;
    const buf = gl.createBuffer();
    gl.bindBuffer(gl.ARRAY_BUFFER, buf);
    gl.bufferData(gl.ARRAY_BUFFER, new Float32Array([-1, -1, 3, -1, -1, 3]), gl.STATIC_DRAW);
    const loc = gl.getAttribLocation(prog, 'a_pos');
    gl.enableVertexAttribArray(loc);
    gl.vertexAttribPointer(loc, 2, gl.FLOAT, false, 0, 0);
    const tex = gl.createTexture();
    gl.bindTexture(gl.TEXTURE_2D, tex);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_S, gl.CLAMP_TO_EDGE);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_WRAP_T, gl.CLAMP_TO_EDGE);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MIN_FILTER, gl.NEAREST);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, gl.NEAREST);
    // NOTE: no UNPACK_FLIP_Y — the shader flips Y itself
    // (screenUv = vec2(v_uv.x, 1.0 - v_uv.y)), exactly like loco;
    // setting FLIP_Y here double-flips and the picture is upside down.
    for (const name of ['u_tex', 'u_resolution', 'u_sourceResolution', 'u_scanPitchPx', 'u_originYPx',
      'u_intensity', 'u_effectsEnabled', 'u_colorMode', 'u_antialiasing', 'u_aaStep', 'u_curvature',
      'u_scanlineDepth', 'u_beamHardness', 'u_beamBloom', 'u_maskStrength', 'u_halationStrength',
      'u_vignetteStrength', 'u_brightnessGain', 'u_targetPalette', 'u_paletteEnabled']) {
      this.uni[name] = gl.getUniformLocation(prog, name);
    }
    this.gl = gl;
    this.tex = tex;
    this.prog = prog;
    this.available = true;
  }

  /** Release GL resources + the context itself (remount/HMR hygiene). */
  dispose(): void {
    const gl = this.gl;
    if (!gl) return;
    try {
      gl.deleteProgram(this.prog);
      gl.deleteTexture(this.tex);
      gl.getExtension('WEBGL_lose_context')?.loseContext();
    } catch { /* already gone */ }
    this.gl = null; this.tex = null; this.prog = null;
    this.available = false;
  }

  draw(src: HTMLCanvasElement, o: CrtDrawOpts): void {
    const gl = this.gl;
    if (!gl || !this.available) return;
    // loco render(): backing size = client size × min(2, devicePixelRatio)
    const el = gl.canvas as HTMLCanvasElement;
    const scale = Math.min(2, window.devicePixelRatio || 1);
    const outW = Math.max(1, Math.round((el.clientWidth || src.width) * scale));
    const outH = Math.max(1, Math.round((el.clientHeight || src.height) * scale));
    if (el.width !== outW || el.height !== outH) {
      el.width = outW;
      el.height = outH;
    }
    const clientH = Math.max(1, el.clientHeight || outH);
    const dpr = outH / clientH;
    const c64PixelSize = Math.max(2, o.c64PixelSize);
    // loco computeCssPitchPx, converted CSS px -> backing px by dpr
    const scanPitchPx = Math.max(2.0, c64PixelSize * o.rasterWidth) * dpr;
    const aaRadius = Math.max(0.75, Math.min(1.5, c64PixelSize * 0.35));

    gl.useProgram(this.prog);
    gl.viewport(0, 0, outW, outH);
    gl.bindTexture(gl.TEXTURE_2D, this.tex);
    gl.texParameteri(gl.TEXTURE_2D, gl.TEXTURE_MAG_FILTER, o.antialiasing ? gl.LINEAR : gl.NEAREST);
    if (src.width !== this.lastSrcW || src.height !== this.lastSrcH) {
      gl.texImage2D(gl.TEXTURE_2D, 0, gl.RGBA, src.width, src.height, 0, gl.RGBA, gl.UNSIGNED_BYTE, null);
      this.lastSrcW = src.width;
      this.lastSrcH = src.height;
    }
    gl.texSubImage2D(gl.TEXTURE_2D, 0, 0, 0, gl.RGBA, gl.UNSIGNED_BYTE, src);

    gl.uniform1i(this.uni.u_tex, 0);
    gl.uniform2f(this.uni.u_resolution, outW, outH);
    gl.uniform2f(this.uni.u_sourceResolution, src.width, src.height);
    gl.uniform1f(this.uni.u_scanPitchPx, scanPitchPx);
    gl.uniform1f(this.uni.u_originYPx, (o.c64OriginY ?? 0) * dpr);
    gl.uniform2f(this.uni.u_aaStep, (aaRadius * dpr) / outW, (aaRadius * dpr) / outH);
    gl.uniform1f(this.uni.u_antialiasing, o.enabled && o.effectsEnabled && o.antialiasing ? 1 : 0);
    gl.uniform1f(this.uni.u_intensity, o.intensity);
    gl.uniform1f(this.uni.u_effectsEnabled, o.effectsEnabled ? 1 : 0);
    gl.uniform1f(this.uni.u_colorMode,
      !o.effectsEnabled ? 0 : o.colorMode === 'bw' ? 1 : o.colorMode === 'mono' ? 2 : 0);
    gl.uniform1f(this.uni.u_curvature, TUNING.curvature);
    gl.uniform1f(this.uni.u_scanlineDepth, TUNING.scanlineDepth);
    gl.uniform1f(this.uni.u_beamHardness, TUNING.beamHardness);
    gl.uniform1f(this.uni.u_beamBloom, TUNING.beamBloom);
    gl.uniform1f(this.uni.u_maskStrength, TUNING.phosphorMaskStrength);
    gl.uniform1f(this.uni.u_halationStrength, TUNING.halationStrength);
    gl.uniform1f(this.uni.u_vignetteStrength, TUNING.vignetteStrength);
    gl.uniform1f(this.uni.u_brightnessGain, TUNING.brightnessGain);
    gl.uniform3fv(this.uni.u_targetPalette, paletteUniformData(C64_PALETTES[o.palette]));
    // loco uploadPaletteUniforms: palette applies only off-current in color mode
    gl.uniform1f(this.uni.u_paletteEnabled,
      o.palette !== 'current' && o.colorMode === 'color' && o.enabled ? 1 : 0);
    gl.drawArrays(gl.TRIANGLES, 0, 3);
  }
}

/** loco applyVisibility() CSS fallback filters (verbatim strings) */
export function crtFallbackFilter(enabled: boolean, colorMode: CrtColorMode): string {
  if (!enabled) return '';
  return colorMode === 'bw' ? 'grayscale(1)'
    : colorMode === 'mono' ? 'grayscale(1) sepia(1) saturate(5) hue-rotate(75deg)'
    : '';
}

/** loco updateCssFallbackStyle() backgrounds, adapted to a style object */
export function crtFallbackBackgrounds(o: {
  rasterWidth: number; intensity: number; c64PixelSize: number; c64OriginY?: number;
}): { backgroundImage: string; backgroundSize: string; backgroundPosition: string } {
  const pitch = Math.max(2.0, o.c64PixelSize * o.rasterWidth);
  const darkAlpha = Math.min(0.82, o.intensity * 0.72).toFixed(3);
  const vigAlpha = Math.min(0.6, o.intensity * 0.42).toFixed(3);
  const litEnd = (pitch * 0.48).toFixed(2);
  const originMod = (((o.c64OriginY ?? 0) % pitch) + pitch) % pitch;
  const slotWidth = Math.max(1, Math.floor(pitch * 0.23 + 0.5));
  const slotSvg = `<svg xmlns="http://www.w3.org/2000/svg" width="6" height="12" viewBox="0 0 6 12"><path d="M0 .5h3M0 12.5h3M3 6.5h3" stroke="black" stroke-opacity="${o.intensity * 0.38}" stroke-width="1"/><path d="M0 0v12M1 0v12M2 0v12M3 0v12M4 0v12M5 0v12" stroke="black" stroke-opacity="${o.intensity * 0.16}" stroke-width=".18"/><path d="M0 11.5h3M3 5.5h3" stroke="black" stroke-opacity="${o.intensity * 0.16}" stroke-width=".6"/></svg>`;
  return {
    backgroundImage: [
      `url("data:image/svg+xml,${encodeURIComponent(slotSvg)}")`,
      `repeating-linear-gradient(to bottom, rgba(0,0,0,0) 0px, rgba(0,0,0,0) ${litEnd}px, rgba(0,0,0,${darkAlpha}) ${litEnd}px, rgba(0,0,0,${darkAlpha}) ${pitch.toFixed(2)}px)`,
      `radial-gradient(ellipse at center, rgba(0,0,0,0) 56%, rgba(0,0,0,${vigAlpha}) 100%)`,
    ].join(', '),
    backgroundSize: `${slotWidth * 6}px ${slotWidth * 12}px, auto, auto`,
    backgroundPosition: `0 0, 0 ${originMod.toFixed(2)}px, 0 0`,
  };
}
