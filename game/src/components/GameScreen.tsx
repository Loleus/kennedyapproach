import { useRef, useEffect } from 'react';
import { inflateSync } from 'fflate';
import { C64_PALETTE } from '../data/c64Palette';
import { ORIGINAL_GRAPHICS } from '../data/originalGraphics';

interface GameScreenProps {
  onExit: () => void;
}

export function GameScreen({ onExit }: GameScreenProps) {
  const canvasRef = useRef<HTMLCanvasElement>(null);

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;

    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const context = ctx; // Local reference for closures

    // Set canvas size to C64 resolution
    canvas.width = 320;
    canvas.height = 200;
    ctx.imageSmoothingEnabled = false;

    // Decompress graphics data
    const decompress = (b64: string): Uint8Array => {
      const binStr = atob(b64);
      const comp = new Uint8Array(binStr.length);
      for (let i = 0; i < binStr.length; i++) {
        comp[i] = binStr.charCodeAt(i);
      }
      return inflateSync(comp);
    };

    // Decode original graphics
    const screen = decompress(ORIGINAL_GRAPHICS.screen);
    const charset = decompress(ORIGINAL_GRAPHICS.charset);
    const bitmap = decompress(ORIGINAL_GRAPHICS.bitmap);

    console.log('Screen data:', screen.length, 'bytes');
    console.log('Charset data:', charset.length, 'bytes');
    console.log('Bitmap data:', bitmap.length, 'bytes');

    // Render the original C64 screen
    function renderScreen() {
      // Clear to black
      context.fillStyle = `rgb(${C64_PALETTE[0].join(',')})`;
      context.fillRect(0, 0, 320, 200);

      // Render screen RAM (40x25 characters)
      for (let row = 0; row < 25; row++) {
        for (let col = 0; col < 40; col++) {
          const screenIdx = row * 40 + col;
          const charCode = screen[screenIdx] || 0;

          // Get character bitmap (8x8)
          const charOffset = (charCode & 0xFF) * 8;

          // Draw each pixel of the character
          for (let py = 0; py < 8; py++) {
            const bits = charset[charOffset + py] || 0;
            for (let px = 0; px < 8; px++) {
              if (bits & (0x80 >> px)) {
                // Foreground pixel - use cyan for now
                context.fillStyle = `rgb(${C64_PALETTE[3].join(',')})`;
                context.fillRect(col * 8 + px, row * 8 + py, 1, 1);
              }
            }
          }
        }
      }
    }

    renderScreen();

    // Handle exit
    const handleKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onExit();
    };
    window.addEventListener('keydown', handleKey);

    return () => {
      window.removeEventListener('keydown', handleKey);
    };
  }, [onExit]);

  return (
    <div className="game-screen">
      <canvas
        ref={canvasRef}
        style={{
          width: '100%',
          height: '100%',
          imageRendering: 'pixelated',
        }}
      />
      <div className="exit-hint">ESC: Exit</div>
    </div>
  );
}
