import { boot } from './port/game';

const canvas = document.getElementById('screen') as HTMLCanvasElement | null;
if (!canvas) throw new Error('missing #screen canvas');
boot(canvas);
