import { useState, useEffect } from 'react';
import { SKILL_LEVELS, AIRPORTS } from '../data/airports';

interface MainMenuProps {
  onStart: () => void;
}

export function MainMenu({ onStart }: MainMenuProps) {
  const [skillLevel, setSkillLevel] = useState(1);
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
    <div className="main-menu-overlay">
      <div className="main-menu">
        <div className="menu-title">KENNEDY APPROACH</div>
        <div className="menu-subtitle">AIR TRAFFIC CONTROL</div>

        <div className="menu-section">
          <div
            className={`menu-item ${selected === 'skill' ? 'selected' : ''}`}
            onClick={() => {
              setSkillLevel((s) => (s + 1) % 5);
              setSelected('skill');
            }}
          >
            SKILL LEVEL: {SKILL_LEVELS[skillLevel - 1].name}
          </div>
          <div className="menu-desc">{SKILL_LEVELS[skillLevel - 1].description}</div>
        </div>

        <div className="menu-section">
          <div
            className={`menu-item ${selected === 'airport' ? 'selected' : ''}`}
            onClick={() => {
              setAirport((a) => (a + 1) % 5);
              setSelected('airport');
            }}
          >
            AIRPORT: {AIRPORTS[airport].code} - {AIRPORTS[airport].name}
          </div>
        </div>

        <div className="menu-section">
          <div
            className={`menu-item start ${selected === 'start' ? 'selected' : ''}`}
            onClick={() => {
              setSelected('start');
              onStart();
            }}
          >
            ► START GAME ◄
          </div>
        </div>

        <div className="menu-hint">
          ARROWS: Navigate | ENTER: Select | Click: Select
        </div>
      </div>
    </div>
  );
}
