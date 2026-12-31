// Language dictionary ported from Locomotion's i18n system
// (Loleus/LOCOMOTION game/src/game/i18n.ts): UI copy keyed by the
// Polish source phrase, [pl, en] pairs, default 'pl';
// chooseLanguage(current, clicked) toggles when the already
// active language is clicked again.  Entries shared with loco
// (ON/OFF, CRT labels, palette/color-mode names, Wybór języka)
// keep loco's exact translations; Kennedy-only phrases follow
// the same pattern.

export type Language = 'pl' | 'en';

const COPY: Record<string, readonly [string, string]> = {
  // shared with Locomotion (verbatim pairs)
  'WŁ.': ['WŁ.', 'ON'],
  'WYŁ.': ['WYŁ.', 'OFF'],
  'Wybór języka': ['Wybór języka', 'Language selection'],
  'DŹWIĘK': ['DŹWIĘK', 'AUDIO'],
  'GRAFIKA': ['GRAFIKA', 'GRAPHICS'],
  'CRT RASTER SHADER': ['EFEKT CRT', 'CRT SCANLINES'],
  'ANTIALIASING': ['WYGŁADZANIE', 'ANTIALIASING'],
  'RASTER WIDTH': ['SZEROKOŚĆ RASTRA', 'RASTER WIDTH'],
  'CRT INTENSITY': ['INTENSYWNOŚĆ CRT', 'CRT INTENSITY'],
  'DISPLAY COLOR': ['KOLOR OBRAZU', 'DISPLAY COLOR'],
  'C64 PALETTE': ['PALETA C64', 'C64 PALETTE'],
  'KOLOR': ['KOLOR', 'COLOR'],
  'CZARNO-BIAŁY': ['CZARNO-BIAŁY', 'B/W'],
  'ZIELONY': ['ZIELONY', 'GREEN'],
  'PAUZA': ['PAUZA', 'PAUSED'],
  'Pauza': ['Pauza', 'Pause'],
  'Turbo': ['Turbo', 'Turbo'],
  // Kennedy menu (same keying pattern)
  'Poziom': ['Poziom', 'Skill'],
  'Lotnisko': ['Lotnisko', 'Airport'],
  'Lot demonstracyjny': ['Lot demonstracyjny', 'Demo flight'],
  'Powtórka z dysku': ['Powtórka z dysku', 'Replay from disk'],
  'START': ['START', 'START'],
  'DEMO': ['DEMO', 'DEMO'],
  'Wczytaj powtórkę z pliku': ['Wczytaj powtórkę z pliku', 'Load replay from file'],
  'Efekty dźwiękowe': ['Efekty dźwiękowe', 'Sound'],
  'Głośność': ['Głośność', 'Volume'],
  'Dźwięki interfejsu': ['Dźwięki interfejsu', 'UI sounds'],
  'Dźwięki radia': ['Dźwięki radia', 'Radio sounds'],
  'Dźwięki alarmów': ['Dźwięki alarmów', 'Alarm sounds'],
  'Test dźwięków': ['Test dźwięków', 'Test sounds'],
  'Pełny ekran': ['Pełny ekran', 'Fullscreen'],
  'Skala': ['Skala', 'Scale'],
  'Dopasuj do ekranu': ['Dopasuj do ekranu', 'Fit screen'],
  'Wstecz': ['Wstecz', 'Back'],
  'Ocena': ['Ocena', 'Evaluation'],
  'Zostałeś zwolniony': ['Zostałeś zwolniony', "You've been fired"],
  'Gratulacje — bez błędów': ['Gratulacje — bez błędów', 'Congratulations — no errors'],
  'Dobra robota': ['Dobra robota', 'Good work'],
  'Awans do GS': ['Awans do GS', 'Promoted to GS'],
  'Katastrofy': ['Katastrofy', 'Crashes'],
  'Błędne wyjścia': ['Błędne wyjścia', 'Bad exits'],
  'Wyjścia z awarią': ['Wyjścia z awarią', 'Exits with emergency'],
  'Minuty konfliktów': ['Minuty konfliktów', 'Conflict minutes'],
  'Minuty opóźnień': ['Minuty opóźnień', 'Delay minutes'],
  'Obsłużone loty': ['Obsłużone loty', 'Completed flights'],
  'Lądowania awaryjne': ['Lądowania awaryjne', 'Emergency landings'],
  'Pensja': ['Pensja', 'Salary'],
  'Premia': ['Premia', 'Bonus'],
  'Suma kariery': ['Suma kariery', 'Career total'],
  'Kontynuuj karierę': ['Kontynuuj karierę', 'Continue career'],
  'Nowa gra': ['Nowa gra', 'New game'],
  'Natychmiastowa powtórka': ['Natychmiastowa powtórka', 'Instant replay'],
  'Zapisz powtórkę': ['Zapisz powtórkę', 'Save replay'],
  'Restart całej gry': ['Restart całej gry', 'Restart entire game'],
  'Wznów': ['Wznów', 'Resume'],
  'Zakończ zmianę': ['Zakończ zmianę', 'End shift'],
  'Wyjście z demo': ['Wyjście z demo', 'Exit demo'],
  'Wstrzymano': ['Wstrzymano', 'Paused'],
  'Powtórka': ['Powtórka', 'Replay'],
}

export function chooseLanguage(current: Language, clicked: Language): Language {
  return current === clicked ? (current === 'pl' ? 'en' : 'pl') : clicked;
}

export function translate(language: Language, phrase: string): string {
  const entry = COPY[phrase];
  if (entry) return entry[language === 'en' ? 1 : 0];
  return phrase;
}
