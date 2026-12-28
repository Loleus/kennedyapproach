import { useState, useEffect } from 'react';
import type { GameConfig } from '../App';
import './MainMenu.css';

interface MainMenuProps {
  onStart: (config: GameConfig) => void;
  onOpenSettings: () => void;
  onOpenCareer: () => void;
  config: GameConfig;
  onConfigChange: (config: GameConfig) => void;
}

const SKILL_LEVELS = [
  { id: 0, name: 'TRAINEE', description: 'Easy - Learn the ropes' },
  { id: 1, name: 'GRAVEYARD', description: 'Light traffic' },
  { id: 2, name: 'AFTERNOON', description: 'Medium traffic' },
  { id: 3, name: 'MORNING', description: 'Heavy traffic' },
  { id: 4, name: 'PRIME TIME', description: 'Rush hour chaos' }
];

const AIRPORTS = [
  { id: 0, name: 'ATLANTA', code: 'ATL' },
  { id: 1, name: 'DALLAS-FT.WORTH', code: 'DFW' },
  { id: 2, name: 'DENVER', code: 'DEN' },
  { id: 3, name: 'WASHINGTON,D.C.', code: 'DCA' },
  { id: 4, name: 'NEW YORK', code: 'JFK' }
];

export function MainMenu({
  onStart,
  onOpenSettings,
  onOpenCareer,
  config,
  onConfigChange
}: MainMenuProps) {
  const [focusedSection, setFocusedSection] = useState<'mode' | 'skill' | 'airport' | 'actions'>('mode');
  const [selectedModeIndex, setSelectedModeIndex] = useState(0);

  const modes = ['CAREER', 'FREE PLAY', 'DEMO'];

  useEffect(() => {
    const handleKey = (e: KeyboardEvent) => {
      switch (e.code) {
        case 'ArrowUp':
          e.preventDefault();
          navigateSection(-1);
          break;
        case 'ArrowDown':
          e.preventDefault();
          navigateSection(1);
          break;
        case 'ArrowLeft':
          e.preventDefault();
          adjustSelection(-1);
          break;
        case 'ArrowRight':
          e.preventDefault();
          adjustSelection(1);
          break;
        case 'Enter':
          e.preventDefault();
          handleEnter();
          break;
        case 'Escape':
          e.preventDefault();
          onOpenSettings();
          break;
      }
    };
    window.addEventListener('keydown', handleKey);
    return () => window.removeEventListener('keydown', handleKey);
  }, [focusedSection, selectedModeIndex, config]);

  const navigateSection = (direction: number) => {
    const sections = ['mode', 'skill', 'airport', 'actions'] as const;
    const currentIndex = sections.indexOf(focusedSection);
    const newIndex = (currentIndex + direction + sections.length) % sections.length;
    setFocusedSection(sections[newIndex]);
  };

  const adjustSelection = (direction: number) => {
    switch (focusedSection) {
      case 'skill':
        const newSkill = (config.skillLevel + direction + 5) % 5;
        onConfigChange({ ...config, skillLevel: newSkill });
        break;
      case 'airport':
        const newAirport = (config.airport + direction + 5) % 5;
        onConfigChange({ ...config, airport: newAirport });
        break;
      case 'mode':
        const newModeIndex = (selectedModeIndex + direction + 3) % 3;
        setSelectedModeIndex(newModeIndex);
        onConfigChange({
          ...config,
          mode: newModeIndex === 0 ? 'career' : newModeIndex === 1 ? 'freeplay' : 'demo'
        });
        break;
    }
  };

  const handleEnter = () => {
    switch (focusedSection) {
      case 'actions':
        onStart(config);
        break;
      default:
        navigateSection(1);
        break;
    }
  };

  return (
    <div className="main-menu">
      <div className="crt-overlay"></div>
      <div className="menu-panel">
        <div className="menu-header">
          <h1>KENNEDY APPROACH</h1>
          <div className="version">v1.0 - WEB EDITION</div>
        </div>

        <div className="menu-body">
          {/* Game Mode Selection */}
          <div className={`menu-section ${focusedSection === 'mode' ? 'focused' : ''}`}>
            <div className="section-label">GAME MODE</div>
            <div className="mode-options">
              {modes.map((mode, idx) => (
                <div
                  key={mode}
                  className={`mode-option ${selectedModeIndex === idx ? 'selected' : ''}`}
                  onClick={() => {
                    setSelectedModeIndex(idx);
                    onConfigChange({
                      ...config,
                      mode: idx === 0 ? 'career' : idx === 1 ? 'freeplay' : 'demo'
                    });
                    setFocusedSection('skill');
                  }}
                >
                  {mode}
                </div>
              ))}
            </div>
          </div>

          {/* Skill Level Selection */}
          <div className={`menu-section ${focusedSection === 'skill' ? 'focused' : ''}`}>
            <div className="section-label">SKILL LEVEL</div>
            <div className="skill-list">
              {SKILL_LEVELS.map((skill) => (
                <div
                  key={skill.id}
                  className={`skill-item ${config.skillLevel === skill.id ? 'selected' : ''}`}
                  onClick={() => {
                    onConfigChange({ ...config, skillLevel: skill.id });
                    setFocusedSection('airport');
                  }}
                >
                  <span className="skill-name">{skill.name}</span>
                  <span className="skill-desc">{skill.description}</span>
                </div>
              ))}
            </div>
          </div>

          {/* Airport Selection */}
          <div className={`menu-section ${focusedSection === 'airport' ? 'focused' : ''}`}>
            <div className="section-label">AIRPORT</div>
            <div className="airport-grid">
              {AIRPORTS.map((airport) => (
                <div
                  key={airport.id}
                  className={`airport-item ${config.airport === airport.id ? 'selected' : ''}`}
                  onClick={() => {
                    onConfigChange({ ...config, airport: airport.id });
                    setFocusedSection('actions');
                  }}
                >
                  <div className="airport-code">{airport.code}</div>
                  <div className="airport-name">{airport.name}</div>
                </div>
              ))}
            </div>
          </div>

          {/* Action Buttons */}
          <div className={`menu-section actions ${focusedSection === 'actions' ? 'focused' : ''}`}>
            <button className="action-btn primary" onClick={() => onStart(config)}>
              START GAME
            </button>
            <button className="action-btn" onClick={onOpenCareer}>
              CAREER STATS
            </button>
            <button className="action-btn" onClick={onOpenSettings}>
              SETTINGS
            </button>
          </div>
        </div>

        <div className="menu-footer">
          <div className="controls-hint">
            ARROWS: Navigate | ENTER: Select | ESC: Settings
          </div>
          <div className="hd-placeholder">
            <span className="badge">HD MODE</span>
            <span className="coming-soon">COMING SOON</span>
          </div>
        </div>
      </div>
    </div>
  );
}
