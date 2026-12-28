import Phaser from 'phaser';
import { KennedyScene } from './KennedyScene';
import { DebugScene } from './DebugScene';

export function createKennedyGame(parentId: string): Phaser.Game {
  const config: Phaser.Types.Core.GameConfig = {
    type: Phaser.AUTO,
    width: 320,
    height: 200,
    parent: parentId,
    backgroundColor: '#000000',
    pixelArt: true,
    scale: {
      mode: Phaser.Scale.FIT,
      autoCenter: Phaser.Scale.CENTER_BOTH,
    },
    scene: [KennedyScene, DebugScene],
  };

  return new Phaser.Game(config);
}
