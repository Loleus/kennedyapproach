import { useState, useEffect } from 'react';
import { GameScreen } from './components/GameScreen';
import './App.css';

export type Screen = 'intro' | 'menu' | 'game';

function App() {
  const [screen, setScreen] = useState<Screen>('intro');

  return (
    <div className="app">
      {screen === 'intro' && <IntroScreen onComplete={() => setScreen('menu')} />}
      {screen === 'menu' && <MenuScreen onStart={() => setScreen('game')} />}
      {screen === 'game' && <GameScreen onExit={() => setScreen('menu')} />}
    </div>
  );
}

function IntroScreen({ onComplete }: { onComplete: () => void }) {
  const [showMenu, setShowMenu] = useState(false);

  useEffect(() => {
    const timer = setTimeout(() => setShowMenu(true), 2000);
    return () => clearTimeout(timer);
  }, []);

  useEffect(() => {
    const handleKey = () => {
      if (showMenu) onComplete();
    };
    window.addEventListener('keydown', handleKey);
    window.addEventListener('click', handleKey);
    return () => {
      window.removeEventListener('keydown', handleKey);
      window.removeEventListener('click', handleKey);
    };
  }, [showMenu, onComplete]);

  return (
    <div className="screen intro-screen">
      <div className="c64-text">
        {!showMenu ? (
          <>
            <div className="line">LOADING KENNEDY APPROACH...</div>
            <div className="line dim">PLEASE DON'T STEAL THIS PROGRAM !</div>
            <div className="line dim">BROKEN BY EAGLE SOFT!</div>
          </>
        ) : (
          <>
            <div className="line title">KENNEDY APPROACH</div>
            <div className="line subtitle">AIR TRAFFIC CONTROL</div>
            <div className="line blink">PRESS ANY KEY</div>
          </>
        )}
      </div>
    </div>
  );
}

function MenuScreen({ onStart }: { onStart: () => void }) {
  const [selected, setSelected] = useState(0);
  const options = ['NEW GAME', 'CONTINUE', 'OPTIONS'];

  useEffect(() => {
    const handleKey = (e: KeyboardEvent) => {
      if (e.key === 'ArrowUp') setSelected((s) => (s - 1 + options.length) % options.length);
      if (e.key === 'ArrowDown') setSelected((s) => (s + 1) % options.length);
      if (e.key === 'Enter') onStart();
    };
    window.addEventListener('keydown', handleKey);
    return () => window.removeEventListener('keydown', handleKey);
  }, [onStart]);

  return (
    <div className="screen menu-screen">
      <div className="c64-text">
        <div className="line title">KENNEDY APPROACH</div>
        <div className="line gap" />
        {options.map((opt, i) => (
          <div key={opt} className={`line option ${i === selected ? 'selected' : ''}`}>
            {i === selected ? '>' : ' '} {opt}
          </div>
        ))}
        <div className="line gap" />
        <div className="line hint">ARROWS: Navigate | ENTER: Select</div>
      </div>
    </div>
  );
}

export default App;
