import type { GameSettings } from '../App';
import './SettingsModal.css';

interface SettingsModalProps {
  settings: GameSettings;
  onSettingsChange: (settings: GameSettings) => void;
  onClose: () => void;
}

export function SettingsModal({ settings, onSettingsChange, onClose }: SettingsModalProps) {
  const toggleSetting = (key: keyof GameSettings) => {
    onSettingsChange({ ...settings, [key]: !settings[key] });
  };

  return (
    <div className="modal-overlay" onClick={onClose}>
      <div className="modal-content" onClick={e => e.stopPropagation()}>
        <div className="modal-header">
          <h2>SETTINGS</h2>
          <button className="close-btn" onClick={onClose}>×</button>
        </div>
        
        <div className="modal-body">
          <div className="setting-group">
            <h3>AUDIO</h3>
            <div className="setting-row">
              <span className="setting-label">Sound Effects</span>
              <button
                className={`toggle-btn ${settings.soundEnabled ? 'on' : 'off'}`}
                onClick={() => toggleSetting('soundEnabled')}
              >
                {settings.soundEnabled ? 'ON' : 'OFF'}
              </button>
            </div>
            <div className="setting-row">
              <span className="setting-label">Music</span>
              <button
                className={`toggle-btn ${settings.musicEnabled ? 'on' : 'off'}`}
                onClick={() => toggleSetting('musicEnabled')}
              >
                {settings.musicEnabled ? 'ON' : 'OFF'}
              </button>
            </div>
          </div>

          <div className="setting-group">
            <h3>DISPLAY</h3>
            <div className="setting-row">
              <span className="setting-label">Show Radar</span>
              <button
                className={`toggle-btn ${settings.showRadar ? 'on' : 'off'}`}
                onClick={() => toggleSetting('showRadar')}
              >
                {settings.showRadar ? 'ON' : 'OFF'}
              </button>
            </div>
            <div className="setting-row">
              <span className="setting-label">Auto Pause</span>
              <button
                className={`toggle-btn ${settings.autoPause ? 'on' : 'off'}`}
                onClick={() => toggleSetting('autoPause')}
              >
                {settings.autoPause ? 'ON' : 'OFF'}
              </button>
            </div>
          </div>

          <div className="setting-group info">
            <h3>ABOUT</h3>
            <p className="info-text">
              Kennedy Approach - Air Traffic Control simulation.
              Originally released for Commodore 64.
              This is a browser-based reconstruction with authentic SID audio.
            </p>
          </div>
        </div>

        <div className="modal-footer">
          <button className="btn-primary" onClick={onClose}>SAVE & CLOSE</button>
        </div>
      </div>
    </div>
  );
}
