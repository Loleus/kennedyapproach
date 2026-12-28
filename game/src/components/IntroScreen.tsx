import { useState, useEffect } from 'react';
import './IntroScreen.css';

export function IntroScreen({ onComplete }: { onComplete: () => void }) {
  const [showMenu, setShowMenu] = useState(false);
  const [selectedIndex, setSelectedIndex] = useState(0);

  useEffect(() => {
    const timer = setTimeout(() => setShowMenu(true), 2500);
    return () => clearTimeout(timer);
  }, []);

  useEffect(() => {
    const handleKey = (e: KeyboardEvent) => {
      if (!showMenu) {
        setShowMenu(true);
        return;
      }
      if (e.code === 'ArrowUp' || e.code === 'ArrowDown') {
        e.preventDefault();
        setSelectedIndex(prev => (e.code === 'ArrowUp' ? prev - 1 : prev + 1 + 2) % 2);
      }
      if (e.code === 'Enter' || e.code === 'Space') {
        e.preventDefault();
        onComplete();
      }
    };
    window.addEventListener('keydown', handleKey);
    return () => window.removeEventListener('keydown', handleKey);
  }, [showMenu, onComplete]);

  return (
    <div className="intro-screen">
      <div className="crt-overlay"></div>
      <div className="intro-content">
        {!showMenu ? (
          <div className="boot-sequence">
            <div className="boot-line">LOADING KENNEDY APPROACH...</div>
            <div className="boot-line dim">PLEASE DON'T STEAL THIS PROGRAM !</div>
            <div className="boot-line dim">BROKEN BY EAGLE SOFT!</div>
          </div>
        ) : (
          <div className="menu-boot">
            <h1 className="game-title">KENNEDY APPROACH</h1>
            <div className="subtitle">AIR TRAFFIC CONTROL</div>
            <div className="press-start">PRESS ANY KEY</div>
            <div className="menu-options">
              <button
                className={`menu-item ${selectedIndex === 0 ? 'selected' : ''}`}
                onClick={() => { setSelectedIndex(0); onComplete(); }}
              >
                NEW GAME
              </button>
              <button
                className={`menu-item ${selectedIndex === 1 ? 'selected' : ''}`}
                onClick={() => { setSelectedIndex(1); onComplete(); }}
              >
                CONTINUE
              </button>
            </div>
          </div>
        )}
      </div>
    </div>
  );
}
