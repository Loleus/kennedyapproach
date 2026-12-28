import { useState, useEffect, useRef } from 'react';
import { GameCanvas, type GameCanvasRef } from './components/GameCanvas';
import { MainMenu } from './components/MainMenu';
import { IntroScreen } from './components/IntroScreen';
import { CareerScreen } from './components/CareerScreen';
import { SettingsModal } from './components/SettingsModal';
import { GameOverScreen } from './components/GameOverScreen';

export type Screen = 'intro' | 'menu' | 'game' | 'career' | 'settings' | 'gameover';

export interface GameSettings {
  soundEnabled: boolean;
  musicEnabled: boolean;
  showRadar: boolean;
  autoPause: boolean;
}

export interface GameConfig {
  skillLevel: number;
  airport: number;
  mode: 'career' | 'freeplay' | 'demo';
}

const DEFAULT_SETTINGS: GameSettings = {
  soundEnabled: true,
  musicEnabled: true,
  showRadar: true,
  autoPause: false
};

const DEFAULT_CONFIG: GameConfig = {
  skillLevel: 1,
  airport: 0,
  mode: 'freeplay'
};

export default function App() {
  const [screen, setScreen] = useState<Screen>('intro');
  const [settings, setSettings] = useState<GameSettings>(() => {
    const saved = localStorage.getItem('kennedy-settings');
    return saved ? { ...DEFAULT_SETTINGS, ...JSON.parse(saved) } : DEFAULT_SETTINGS;
  });
  const [config, setConfig] = useState<GameConfig>(DEFAULT_CONFIG);
  const [lastGameStats, setLastGameStats] = useState<{
    score: number;
    crashes: number;
    completions: number;
    conflicts: number;
  } | null>(null);
  const gameRef = useRef<GameCanvasRef>(null);

  useEffect(() => {
    localStorage.setItem('kennedy-settings', JSON.stringify(settings));
  }, [settings]);

  const startGame = (newConfig: GameConfig) => {
    setConfig(newConfig);
    setScreen('game');
  };

  const handleGameOver = (stats: { score: number; crashes: number; completions: number; conflicts: number }) => {
    setLastGameStats(stats);
    setScreen('gameover');
  };

  const handleReturnToMenu = () => {
    setScreen('menu');
  };

  return (
    <div className="game-container">
      {screen === 'intro' && (
        <IntroScreen onComplete={() => setScreen('menu')} />
      )}
      {screen === 'menu' && (
        <MainMenu
          onStart={startGame}
          onOpenSettings={() => setScreen('settings')}
          onOpenCareer={() => setScreen('career')}
          config={config}
          onConfigChange={setConfig}
        />
      )}
      {screen === 'settings' && (
        <SettingsModal
          settings={settings}
          onSettingsChange={setSettings}
          onClose={() => setScreen('menu')}
        />
      )}
      {screen === 'career' && (
        <CareerScreen onBack={() => setScreen('menu')} />
      )}
      {screen === 'game' && (
        <GameCanvas
          ref={gameRef}
          config={config}
          settings={settings}
          onGameOver={handleGameOver}
        />
      )}
      {screen === 'gameover' && lastGameStats && (
        <GameOverScreen
          stats={lastGameStats}
          onPlayAgain={() => startGame(config)}
          onMainMenu={handleReturnToMenu}
        />
      )}
    </div>
  );
}
