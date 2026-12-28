import { useEffect } from 'react';
import './GameOverScreen.css';

interface GameOverScreenProps {
  stats: {
    score: number;
    crashes: number;
    completions: number;
    conflicts: number;
  };
  onPlayAgain: () => void;
  onMainMenu: () => void;
}

export function GameOverScreen({ stats, onPlayAgain, onMainMenu }: GameOverScreenProps) {
  // Update career data
  useEffect(() => {
    const updateCareer = () => {
      const saved = localStorage.getItem('kennedy-career');
      const career = saved ? JSON.parse(saved) : {
        gamesPlayed: 0,
        totalScore: 0,
        bestScore: 0,
        totalCrashes: 0,
        totalCompletions: 0,
        rank: 'GS-1',
        salary: 25000,
        promotions: 0,
        airportsUnlocked: [0]
      };

      career.gamesPlayed++;
      career.totalScore += stats.score;
      career.bestScore = Math.max(career.bestScore, stats.score);
      career.totalCrashes += stats.crashes;
      career.totalCompletions += stats.completions;

      // Check for promotion
      const RANKS = ['GS-1', 'GS-2', 'GS-3', 'GS-4', 'GS-5', 'GS-6', 'GS-7', 'GS-8', 'GS-9', 'GS-10', 'GS-11'];
      const currentRankIndex = RANKS.indexOf(career.rank);
      const newRankThreshold = (currentRankIndex + 1) * 10000;
      
      if (career.totalScore >= newRankThreshold && currentRankIndex < RANKS.length - 1) {
        career.rank = RANKS[currentRankIndex + 1];
        career.salary += 5000;
        career.promotions++;
        
        // Unlock new airport on promotion
        const airportIndex = career.promotions;
        if (airportIndex < 5 && !career.airportsUnlocked.includes(airportIndex)) {
          career.airportsUnlocked.push(airportIndex);
        }
      }

      localStorage.setItem('kennedy-career', JSON.stringify(career));
    };

    updateCareer();
  }, [stats]);

  const getRating = () => {
    if (stats.crashes === 0 && stats.completions >= 10) return 'EXCELLENT';
    if (stats.crashes <= 1 && stats.completions >= 5) return 'GOOD';
    if (stats.crashes <= 3) return 'FAIR';
    return 'POOR';
  };

  const getRatingClass = () => {
    const rating = getRating();
    return rating.toLowerCase();
  };

  return (
    <div className="gameover-screen">
      <div className="crt-overlay"></div>
      <div className="gameover-panel">
        <div className="gameover-header">
          <h1>SHIFT COMPLETE</h1>
          <div className={`rating ${getRatingClass()}`}>{getRating()}</div>
        </div>

        <div className="gameover-body">
          <div className="score-display">
            <div className="score-label">FINAL SCORE</div>
            <div className="score-value">{stats.score.toLocaleString()}</div>
          </div>

          <div className="stats-summary">
            <div className="summary-item">
              <span className="summary-icon">✓</span>
              <span className="summary-value">{stats.completions}</span>
              <span className="summary-label">Completed</span>
            </div>
            <div className="summary-item">
              <span className="summary-icon">✕</span>
              <span className="summary-value">{stats.crashes}</span>
              <span className="summary-label">Crashes</span>
            </div>
            <div className="summary-item">
              <span className="summary-icon">⚠</span>
              <span className="summary-value">{stats.conflicts}</span>
              <span className="summary-label">Conflicts</span>
            </div>
          </div>

          <div className="bonus-calculation">
            <div className="bonus-row">
              <span>Flight Completions</span>
              <span>+{stats.completions * 100}</span>
            </div>
            <div className="bonus-row">
              <span>Safety Bonus</span>
              <span>+{Math.max(0, 500 - stats.crashes * 250)}</span>
            </div>
            <div className="bonus-row">
              <span>Efficiency</span>
              <span>+{Math.max(0, 200 - stats.conflicts * 50)}</span>
            </div>
            <div className="bonus-row total">
              <span>TOTAL</span>
              <span>{stats.score.toLocaleString()}</span>
            </div>
          </div>
        </div>

        <div className="gameover-actions">
          <button className="action-btn primary" onClick={onPlayAgain}>
            PLAY AGAIN
          </button>
          <button className="action-btn" onClick={onMainMenu}>
            MAIN MENU
          </button>
        </div>
      </div>
    </div>
  );
}
