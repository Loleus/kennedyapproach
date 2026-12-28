export interface Vector2 {
  x: number;
  y: number;
}

export interface Runway {
  id: number;
  x: number;
  y: number;
  heading: number;
  length: number;
  width: number;
  occupied: boolean;
  approachingAircraft: string | null;
}

export interface VOR {
  id: string;
  x: number;
  y: number;
  frequency: string;
}

export interface Aircraft {
  id: string;
  callsign: string;
  type: string;
  airline: { code: string; name: string; color: string };
  x: number;
  y: number;
  targetX: number;
  targetY: number;
  altitude: number;
  speed: number;
  heading: number;
  targetAltitude: number;
  targetSpeed: number;
  state: 'approaching' | 'holding' | 'landing' | 'landed' | 'departing' | 'crashed';
  fuel: number;
  emergency: boolean;
  assignedRunway: number | null;
  holdingPattern: boolean;
  holdTimer: number;
  clearedToLand: boolean;
  landed: boolean;
  crashed: boolean;
  trail: Vector2[];
}

export interface ATCMessage {
  text: string;
  type: 'info' | 'warning' | 'danger' | 'success' | 'emergency';
  time: number;
}

export interface GameStats {
  crashes: number;
  completions: number;
  conflicts: number;
  emergencyLandings: number;
  flightDelays: number;
  badExits: number;
}

export interface GameState {
  phase: 'briefing' | 'playing' | 'paused' | 'gameover';
  time: number;
  score: number;
  aircraft: Aircraft[];
  runways: Runway[];
  messages: ATCMessage[];
  spawnTimer: number;
  spawnInterval: number;
  maxAircraft: number;
  stats: GameStats;
  weather: 'clear' | 'cloudy' | 'rain' | 'storm' | 'fog';
  visibility: number;
  selectedAircraft: string | null;
  paused: boolean;
  gameTime: number;
  shiftDuration: number;
}
