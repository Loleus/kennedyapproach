import type { Runway, VOR } from './types';

export interface AirportData {
  id: number;
  code: string;
  name: string;
  city: string;
  runways: Omit<Runway, 'id' | 'occupied' | 'approachingAircraft'>[];
  vors: VOR[];
  centerX: number;
  centerY: number;
}

export interface SkillLevel {
  id: number;
  name: string;
  description: string;
  spawnInterval: number;
  maxAircraft: number;
  speedMultiplier: number;
  scoreMultiplier: number;
  fuelDrainRate: number;
}

export const AIRPORTS: AirportData[] = [
  {
    id: 0,
    code: 'ATL',
    name: 'Hartsfield-Jackson',
    city: 'Atlanta',
    centerX: 160,
    centerY: 100,
    runways: [
      { x: 160, y: 140, heading: 0, length: 60, width: 8 },
      { x: 160, y: 60, heading: 180, length: 60, width: 8 }
    ],
    vors: [
      { id: 'ATL', x: 80, y: 50, frequency: '116.9' },
      { id: 'ATL', x: 240, y: 150, frequency: '116.9' },
      { id: 'PEK', x: 100, y: 150, frequency: '117.1' },
      { id: 'PEK', x: 220, y: 50, frequency: '117.1' }
    ]
  },
  {
    id: 1,
    code: 'DFW',
    name: 'Dallas-Fort Worth',
    city: 'Dallas',
    centerX: 160,
    centerY: 100,
    runways: [
      { x: 100, y: 140, heading: 45, length: 50, width: 8 },
      { x: 220, y: 140, heading: 135, length: 50, width: 8 },
      { x: 100, y: 60, heading: 225, length: 50, width: 8 },
      { x: 220, y: 60, heading: 315, length: 50, width: 8 }
    ],
    vors: [
      { id: 'DFW', x: 160, y: 30, frequency: '115.4' },
      { id: 'DFW', x: 160, y: 170, frequency: '115.4' },
      { id: 'CVE', x: 50, y: 100, frequency: '116.8' },
      { id: 'CVE', x: 270, y: 100, frequency: '116.8' }
    ]
  },
  {
    id: 2,
    code: 'DEN',
    name: 'Denver International',
    city: 'Denver',
    centerX: 160,
    centerY: 100,
    runways: [
      { x: 160, y: 150, heading: 0, length: 70, width: 10 },
      { x: 160, y: 50, heading: 180, length: 70, width: 10 }
    ],
    vors: [
      { id: 'DEN', x: 60, y: 60, frequency: '114.9' },
      { id: 'DEN', x: 260, y: 60, frequency: '114.9' },
      { id: 'DEN', x: 60, y: 140, frequency: '114.9' },
      { id: 'DEN', x: 260, y: 140, frequency: '114.9' }
    ]
  },
  {
    id: 3,
    code: 'DCA',
    name: 'Ronald Reagan Washington',
    city: 'Washington D.C.',
    centerX: 160,
    centerY: 100,
    runways: [
      { x: 120, y: 140, heading: 30, length: 55, width: 8 },
      { x: 200, y: 140, heading: 150, length: 55, width: 8 },
      { x: 120, y: 60, heading: 210, length: 55, width: 8 },
      { x: 200, y: 60, heading: 330, length: 55, width: 8 }
    ],
    vors: [
      { id: 'DCA', x: 160, y: 20, frequency: '111.0' },
      { id: 'DCA', x: 160, y: 180, frequency: '111.0' },
      { id: 'BAL', x: 40, y: 100, frequency: '115.1' },
      { id: 'BAL', x: 280, y: 100, frequency: '115.1' }
    ]
  },
  {
    id: 4,
    code: 'JFK',
    name: 'John F. Kennedy',
    city: 'New York',
    centerX: 160,
    centerY: 100,
    runways: [
      { x: 100, y: 140, heading: 45, length: 60, width: 8 },
      { x: 220, y: 140, heading: 135, length: 60, width: 8 },
      { x: 100, y: 60, heading: 225, length: 60, width: 8 },
      { x: 220, y: 60, heading: 315, length: 60, width: 8 }
    ],
    vors: [
      { id: 'JFK', x: 80, y: 40, frequency: '115.9' },
      { id: 'JFK', x: 240, y: 40, frequency: '115.9' },
      { id: 'JFK', x: 80, y: 160, frequency: '115.9' },
      { id: 'JFK', x: 240, y: 160, frequency: '115.9' },
      { id: 'LGA', x: 160, y: 20, frequency: '113.1' },
      { id: 'EWR', x: 160, y: 180, frequency: '112.7' }
    ]
  }
];

export const SKILL_LEVELS: SkillLevel[] = [
  {
    id: 0,
    name: 'TRAINEE',
    description: 'Easy - Learn the ropes',
    spawnInterval: 15,
    maxAircraft: 4,
    speedMultiplier: 0.7,
    scoreMultiplier: 1.0,
    fuelDrainRate: 0.3
  },
  {
    id: 1,
    name: 'GRAVEYARD',
    description: 'Light traffic',
    spawnInterval: 12,
    maxAircraft: 6,
    speedMultiplier: 0.85,
    scoreMultiplier: 1.5,
    fuelDrainRate: 0.4
  },
  {
    id: 2,
    name: 'AFTERNOON',
    description: 'Medium traffic',
    spawnInterval: 9,
    maxAircraft: 8,
    speedMultiplier: 1.0,
    scoreMultiplier: 2.0,
    fuelDrainRate: 0.5
  },
  {
    id: 3,
    name: 'MORNING',
    description: 'Heavy traffic',
    spawnInterval: 6,
    maxAircraft: 12,
    speedMultiplier: 1.2,
    scoreMultiplier: 3.0,
    fuelDrainRate: 0.6
  },
  {
    id: 4,
    name: 'PRIME TIME',
    description: 'Rush hour chaos',
    spawnInterval: 4,
    maxAircraft: 16,
    speedMultiplier: 1.5,
    scoreMultiplier: 5.0,
    fuelDrainRate: 0.8
  }
];

export const C64_COLORS = {
  black: '#000000',
  white: '#ffffff',
  red: '#880000',
  cyan: '#aaffee',
  purple: '#cc44cc',
  green: '#00cc55',
  blue: '#0000aa',
  yellow: '#eeee77',
  orange: '#dd8855',
  brown: '#664400',
  lightRed: '#ff7777',
  darkGray: '#333333',
  mediumGray: '#777777',
  lightGreen: '#aaff66',
  lightBlue: '#0088ff',
  lightGray: '#bbbbbb'
};

export const ATC_COMMANDS = [
  'TURN RIGHT',
  'TURN LEFT',
  'DESCEND',
  'CLIMB',
  'HOLD R. AT VOR',
  'HOLD L. AT VOR',
  'CLEAR TO LAND',
  'GO AROUND',
  'SAY HEADING',
  'SAY ALTITUDE'
];

export const AIRCRAFT_TYPES = [
  { code: 'B737', name: 'Boeing 737', size: 1, speed: 1.0 },
  { code: 'A320', name: 'Airbus A320', size: 1, speed: 1.0 },
  { code: 'B747', name: 'Boeing 747', size: 2, speed: 0.9 },
  { code: 'B777', name: 'Boeing 777', size: 2, speed: 1.1 },
  { code: 'A330', name: 'Airbus A330', size: 2, speed: 1.0 },
  { code: 'B787', name: 'Boeing 787', size: 2, speed: 1.1 },
  { code: 'A380', name: 'Airbus A380', size: 3, speed: 0.85 },
  { code: 'CRJ', name: 'Canadair CRJ', size: 1, speed: 1.2 },
  { code: 'E175', name: 'Embraer E175', size: 1, speed: 1.1 }
];
