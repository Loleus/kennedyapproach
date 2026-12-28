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

  const handleStart = () => {
    setShowMenu(false);
  };

  return (
    <div className="app">
      <div id="game-container" className="game-container" />

      {showMenu && (
        <MainMenu onStart={handleStart} />
      )}
    </div>
  );
}

export default App;
