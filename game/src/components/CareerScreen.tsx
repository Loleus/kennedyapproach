import './CareerScreen.css';

interface CareerScreenProps {
  onBack: () => void;
}

// Career stats stored in localStorage
interface CareerData {
  gamesPlayed: number;
  totalScore: number;
  bestScore: number;
  totalCrashes: number;
  totalCompletions: number;
  rank: string;
  salary: number;
  promotions: number;
  airportsUnlocked: number[];
}

const RANKS = ['GS-1', 'GS-2', 'GS-3', 'GS-4', 'GS-5', 'GS-6', 'GS-7', 'GS-8', 'GS-9', 'GS-10', 'GS-11'];

const loadCareerData = (): CareerData => {
  const saved = localStorage.getItem('kennedy-career');
  if (saved) {
    return JSON.parse(saved);
  }
  return {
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
};

export function CareerScreen({ onBack }: CareerScreenProps) {
  const career = loadCareerData();
  const rankIndex = RANKS.indexOf(career.rank);
  const nextRank = rankIndex < RANKS.length - 1 ? RANKS[rankIndex + 1] : 'MAX';
  const progressToNext = career.totalScore / ((rankIndex + 1) * 10000) * 100;

  return (
    <div className="career-screen">
      <div className="crt-overlay"></div>
      <div className="career-panel">
        <div className="career-header">
          <h1>CAREER PROGRESS</h1>
          <button className="back-btn" onClick={onBack}>← BACK</button>
        </div>

        <div className="career-body">
          <div className="rank-section">
            <div className="current-rank">
              <div className="rank-badge">{career.rank}</div>
              <div className="rank-info">
                <div className="rank-label">CURRENT RANK</div>
                <div className="rank-salary">${career.salary.toLocaleString()}/year</div>
              </div>
            </div>
            <div className="progress-bar">
              <div className="progress-fill" style={{ width: `${Math.min(progressToNext, 100)}%` }}></div>
              <div className="progress-text">
                Next: {nextRank} ({Math.min(Math.round(progressToNext), 100)}%)
              </div>
            </div>
          </div>

          <div className="stats-grid">
            <div className="stat-card">
              <div className="stat-icon">✈</div>
              <div className="stat-value">{career.totalCompletions}</div>
              <div className="stat-label">Flights Completed</div>
            </div>
            <div className="stat-card">
              <div className="stat-icon">💥</div>
              <div className="stat-value">{career.totalCrashes}</div>
              <div className="stat-label">Total Crashes</div>
            </div>
            <div className="stat-card">
              <div className="stat-icon">🏆</div>
              <div className="stat-value">{career.bestScore.toLocaleString()}</div>
              <div className="stat-label">Best Score</div>
            </div>
            <div className="stat-card">
              <div className="stat-icon">📊</div>
              <div className="stat-value">{career.totalScore.toLocaleString()}</div>
              <div className="stat-label">Total Score</div>
            </div>
            <div className="stat-card">
              <div className="stat-icon">🎮</div>
              <div className="stat-value">{career.gamesPlayed}</div>
              <div className="stat-label">Games Played</div>
            </div>
            <div className="stat-card">
              <div className="stat-icon">⬆</div>
              <div className="stat-value">{career.promotions}</div>
              <div className="stat-label">Promotions</div>
            </div>
          </div>

          <div className="airports-section">
            <h3>UNLOCKED AIRPORTS</h3>
            <div className="airport-list">
              {['ATL', 'DFW', 'DEN', 'DCA', 'JFK'].map((code, idx) => (
                <div
                  key={code}
                  className={`airport-badge ${career.airportsUnlocked.includes(idx) ? 'unlocked' : 'locked'}`}
                >
                  {code}
                  {!career.airportsUnlocked.includes(idx) && <span className="lock-icon">🔒</span>}
                </div>
              ))}
            </div>
          </div>

          <div className="performance-section">
            <h3>PERFORMANCE RATING</h3>
            <div className="rating-display">
              <div className="rating-stars">
                {[1, 2, 3, 4, 5].map(star => (
                  <span
                    key={star}
                    className={`star ${career.totalCompletions / Math.max(career.gamesPlayed, 1) >= star * 5 ? 'filled' : ''}`}
                  >
                    ★
                  </span>
                ))}
              </div>
              <div className="rating-text">
                {career.totalCrashes === 0 && career.totalCompletions > 0
                  ? 'EXCELLENT - No crashes!'
                  : career.totalCrashes < career.totalCompletions / 5
                  ? 'GOOD - Keep improving'
                  : 'NEEDS WORK - Focus on safety'}
              </div>
            </div>
          </div>
        </div>
      </div>
    </div>
  );
}
