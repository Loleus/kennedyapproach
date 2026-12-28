import { useRef, useEffect, forwardRef, useImperativeHandle } from 'react';
import { useGameEngine } from '../game/useGameEngine';
import type { GameConfig, GameSettings } from '../App';
import './GameCanvas.css';

export interface GameCanvasRef {
  pause: () => void;
  resume: () => void;
  restart: () => void;
}

interface GameCanvasProps {
  config: GameConfig;
  settings: GameSettings;
  onGameOver: (stats: { score: number; crashes: number; completions: number; conflicts: number }) => void;
}

export const GameCanvas = forwardRef<GameCanvasRef, GameCanvasProps>(
  ({ config, settings, onGameOver }, ref) => {
    const canvasRef = useRef<HTMLCanvasElement>(null);
    const {
      initialize,
      start,
      pause,
      resume,
      restart,
      cleanup
    } = useGameEngine(canvasRef, config, settings, onGameOver);

    useImperativeHandle(ref, () => ({
      pause,
      resume,
      restart
    }));

    useEffect(() => {
      if (canvasRef.current) {
        initialize();
        start();
      }
      return () => cleanup();
    }, [initialize, start, cleanup]);

    return (
      <div className="game-canvas-container">
        <div className="crt-overlay"></div>
        <canvas
          ref={canvasRef}
          className="game-canvas"
          width={320}
          height={200}
        />
        <div className="scanlines"></div>
      </div>
    );
  }
);

GameCanvas.displayName = 'GameCanvas';
