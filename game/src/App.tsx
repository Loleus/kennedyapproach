import { useState, useEffect, useRef } from 'react';
import { C64_PALETTE } from './data/c64Palette';
import { ORIGINAL_GRAPHICS } from './data/originalGraphics';
import { AIRPORTS, SKILL_LEVELS } from './data/airports';
import './App.css';

type Screen = 'game' | 'menu';

function App() {
  const [screen, setScreen] = useState<Screen>('menu');

  return (
    <div className="app">
      {screen === 'menu' && <MainMenu onStart={() => setScreen('game')} />}
      {screen === 'game' && <GameScreen onExit={() => setScreen('menu')} />}
    </div>
  );
}

function MainMenu({ onStart }: { onStart: () => void }) {
  const [skillLevel, setSkillLevel] = useState(0);
  const [airport, setAirport] = useState(0);
  const [selected, setSelected] = useState<'skill' | 'airport' | 'start'>('skill');

  useEffect(() => {
    const handleKey = (e: KeyboardEvent) => {
      switch (e.key) {
        case 'ArrowUp':
          if (selected === 'skill') setSkillLevel((s) => (s - 1 + 5) % 5);
          if (selected === 'airport') setAirport((a) => (a - 1 + 5) % 5);
          break;
        case 'ArrowDown':
          if (selected === 'skill') setSkillLevel((s) => (s + 1) % 5);
          if (selected === 'airport') setAirport((a) => (a + 1) % 5);
          break;
        case 'ArrowLeft':
          if (selected === 'airport') setSelected('skill');
          if (selected === 'start') setSelected('airport');
          break;
        case 'ArrowRight':
          if (selected === 'skill') setSelected('airport');
          if (selected === 'airport') setSelected('start');
          break;
        case 'Enter':
          if (selected === 'start') onStart();
          break;
      }
    };
    window.addEventListener('keydown', handleKey);
    return () => window.removeEventListener('keydown', handleKey);
  }, [selected, onStart]);

  return (
    <div className="screen menu-screen">
      <div className="c64-container">
        <div className="c64-title">KENNEDY APPROACH</div>
        <div className="c64-subtitle">AIR TRAFFIC CONTROL</div>

        <div className="menu-section">
          <div className={`menu-item ${selected === 'skill' ? 'selected' : ''}`}>
            SKILL LEVEL: {SKILL_LEVELS[skillLevel].name}
          </div>
          <div className="menu-desc">{SKILL_LEVELS[skillLevel].description}</div>
        </div>

        <div className="menu-section">
          <div className={`menu-item ${selected === 'airport' ? 'selected' : ''}`}>
            AIRPORT: {AIRPORTS[airport].code} - {AIRPORTS[airport].city}
          </div>
        </div>

        <div className="menu-section">
          <div className={`menu-item start ${selected === 'start' ? 'selected' : ''}`}>
            ► START GAME ◄
          </div>
        </div>

        <div className="menu-hint">
          ARROWS: Navigate | ENTER: Select
        </div>
      </div>
    </div>
  );
}

function GameScreen({ onExit }: { onExit: () => void }) {
  const canvasRef = useRef<HTMLCanvasElement>(null);

  useEffect(() => {
    const canvas = canvasRef.current;
    if (!canvas) return;

    const ctx = canvas.getContext('2d');
    if (!ctx) return;

    const context = ctx;
    canvas.width = 320;
    canvas.height = 200;
    context.imageSmoothingEnabled = false;

    // Decode base64 data
    const decode = (b64: string): Uint8Array => {
      const binStr = atob(b64);
      const arr = new Uint8Array(binStr.length);
      for (let i = 0; i < binStr.length; i++) {
        arr[i] = binStr.charCodeAt(i);
      }
      return arr;
    };

    const screen = decode(ORIGINAL_GRAPHICS.screen);
    const charset = decode(ORIGINAL_GRAPHICS.charset);

    function renderScreen() {
      context.fillStyle = `rgb(${C64_PALETTE[0].join(',')})`;
      context.fillRect(0, 0, 320, 200);

      for (let row = 0; row < 25; row++) {
        for (let col = 0; col < 40; col++) {
          const screenIdx = row * 40 + col;
          const charCode = screen[screenIdx] || 0;
          const charOffset = (charCode & 0xFF) * 8;

          for (let py = 0; py < 8; py++) {
            const bits = charset[charOffset + py] || 0;
            for (let px = 0; px < 8; px++) {
              if (bits & (0x80 >> px)) {
                context.fillStyle = `rgb(${C64_PALETTE[3].join(',')})`;
                context.fillRect(col * 8 + px, row * 8 + py, 1, 1);
              }
            }
          }
        }
      }
    }

    renderScreen();

    const handleKey = (e: KeyboardEvent) => {
      if (e.key === 'Escape') onExit();
    };
    window.addEventListener('keydown', handleKey);

    return () => window.removeEventListener('keydown', handleKey);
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

export default App;
