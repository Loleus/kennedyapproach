import { useEffect, useState } from 'react';
import { createKennedyGame } from './phaser/createGame';
import { MainMenu } from './components/MainMenu';
import './App.css';

function App() {
  const [showMenu, setShowMenu] = useState(true);

  useEffect(() => {
    // Create Phaser game
    const game = createKennedyGame('game-container');

    return () => {
      game.destroy(true);
    };
  }, []);

  return (
    <div className="app">
      <div id="game-container" className="game-container" />

      {showMenu && (
        <MainMenu onStart={() => setShowMenu(false)} />
      )}
    </div>
  );
}

export default App;
