import { useCallback, useRef } from 'react';
import type { RefObject } from 'react';
import { GameEngine } from './GameEngine';
import type { GameConfig, GameSettings } from '../App';

export function useGameEngine(
  canvasRef: RefObject<HTMLCanvasElement>,
  config: GameConfig,
  settings: GameSettings,
  onGameOver: (stats: { score: number; crashes: number; completions: number; conflicts: number }) => void
) {
  const engineRef = useRef<GameEngine | null>(null);

  const initialize = useCallback(() => {
    if (!canvasRef.current || engineRef.current) return;
    engineRef.current = new GameEngine(
      canvasRef.current,
      config,
      settings,
      onGameOver
    );
  }, [canvasRef, config, settings, onGameOver]);

  const start = useCallback(() => {
    engineRef.current?.start();
  }, []);

  const pause = useCallback(() => {
    engineRef.current?.pause();
  }, []);

  const resume = useCallback(() => {
    engineRef.current?.resume();
  }, []);

  const restart = useCallback(() => {
    engineRef.current?.restart();
  }, []);

  const cleanup = useCallback(() => {
    engineRef.current?.destroy();
    engineRef.current = null;
  }, []);

  return { initialize, start, pause, resume, restart, cleanup };
}
