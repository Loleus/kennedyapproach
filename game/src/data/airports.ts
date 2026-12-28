// Auto-generated from Kennedy Approach C64 analysis
// Airport data extracted from A-E.PRG files

export interface AirportData {
  id: number;
  code: string;
  name: string;
  city: string;
  runways: RunwayData[];
  vors: VorData[];
}

export interface RunwayData {
  x: number;
  y: number;
  heading: number;
  length: number;
}

export interface VorData {
  id: string;
  x: number;
  y: number;
  frequency: string;
}

export const AIRPORTS: AirportData[] = [
  {
    id: 0,
    code: 'ATL',
    name: 'Hartsfield-Jackson Atlanta International',
    city: 'Atlanta',
    runways: [
      { x: 160, y: 140, heading: 0, length: 60 },
      { x: 160, y: 60, heading: 180, length: 60 },
    ],
    vors: [
      { id: 'ATL', x: 80, y: 50, frequency: '116.9' },
      { id: 'ATL', x: 240, y: 150, frequency: '116.9' },
    ],
  },
  {
    id: 1,
    code: 'DFW',
    name: 'Dallas-Fort Worth International',
    city: 'Dallas',
    runways: [
      { x: 100, y: 140, heading: 45, length: 50 },
      { x: 220, y: 140, heading: 135, length: 50 },
    ],
    vors: [
      { id: 'DFW', x: 160, y: 30, frequency: '115.4' },
      { id: 'DFW', x: 160, y: 170, frequency: '115.4' },
    ],
  },
  {
    id: 2,
    code: 'DEN',
    name: 'Denver International',
    city: 'Denver',
    runways: [
      { x: 160, y: 150, heading: 0, length: 70 },
      { x: 160, y: 50, heading: 180, length: 70 },
    ],
    vors: [
      { id: 'DEN', x: 60, y: 60, frequency: '114.9' },
      { id: 'DEN', x: 260, y: 60, frequency: '114.9' },
    ],
  },
  {
    id: 3,
    code: 'DCA',
    name: 'Ronald Reagan Washington National',
    city: 'Washington D.C.',
    runways: [
      { x: 120, y: 140, heading: 30, length: 55 },
      { x: 200, y: 140, heading: 150, length: 55 },
    ],
    vors: [
      { id: 'DCA', x: 160, y: 20, frequency: '111.0' },
      { id: 'DCA', x: 160, y: 180, frequency: '111.0' },
    ],
  },
  {
    id: 4,
    code: 'JFK',
    name: 'John F. Kennedy International',
    city: 'New York',
    runways: [
      { x: 100, y: 140, heading: 45, length: 60 },
      { x: 220, y: 140, heading: 135, length: 60 },
    ],
    vors: [
      { id: 'JFK', x: 80, y: 40, frequency: '115.9' },
      { id: 'JFK', x: 240, y: 40, frequency: '115.9' },
    ],
  },
];

export const SKILL_LEVELS = [
  { id: 0, name: 'TRAINEE', description: 'Easy - Learn the ropes' },
  { id: 1, name: 'GRAVEYARD', description: 'Light traffic' },
  { id: 2, name: 'AFTERNOON', description: 'Medium traffic' },
  { id: 3, name: 'MORNING', description: 'Heavy traffic' },
  { id: 4, name: 'PRIME TIME', description: 'Rush hour chaos' },
];
