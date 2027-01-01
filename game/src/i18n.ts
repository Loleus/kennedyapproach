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
  'ZASADY': ['ZASADY', 'RULES'],
  'CEL: sprowadzaj samoloty na lądowanie i wypuszczaj odloty poza ekran. Obsłużone loty dają punkty; kolizje, złe wyjścia i długie konflikty je zabierają.':
    ['CEL: sprowadzaj samoloty na lądowanie i wypuszczaj odloty poza ekran. Obsłużone loty dają punkty; kolizje, złe wyjścia i długie konflikty je zabierają.',
     'GOAL: bring aircraft in to land and release departures off the scope. Completed flights earn points; collisions, bad exits and long conflicts lose them.'],
  'STEROWANIE: przytrzymaj mysz i przeciągnij, aby ustawić kurs i wysokość; zwolnienie wysyła rozkaz (słychać potwierdzenie). Klawisze: A/D lub strzałki — kurs, W/S — wysokość co 500 ft, Spacja — transmituj, Enter — kontakt, H — oczekiwanie w powietrzu, Backspace — wypuść poza ekran, Tab — następny samolot, F1 — pauza, Esc — koniec zmiany.':
    ['STEROWANIE: przytrzymaj mysz i przeciągnij, aby ustawić kurs i wysokość; zwolnienie wysyła rozkaz (słychać potwierdzenie). Klawisze: A/D lub strzałki — kurs, W/S — wysokość co 500 ft, Spacja — transmituj, Enter — kontakt, H — oczekiwanie w powietrzu, Backspace — wypuść poza ekran, Tab — następny samolot, F1 — pauza, Esc — koniec zmiany.',
     'CONTROLS: hold the mouse and drag to set heading and altitude; releasing transmits the order (with a voice confirmation). Keys: A/D or arrows — heading, W/S — altitude in 500 ft steps, Space — transmit, Enter — contact, H — hold, Backspace — release off-scope, Tab — next aircraft, F1 — pause, Esc — end shift.'],
  'LĄDOWANIE: samolot lecący na to lotnisko musi zejść do 0 ft dokładnie nad pasem, ustawiony na kurs pasa (np. ATL: 270). Po przyziemieniu toczy się prosto do końca pasa. Kropki wzdłuż pasa to tylko jego oznaczenie — nie ma osobnego pułapu progowego.':
    ['LĄDOWANIE: samolot lecący na to lotnisko musi zejść do 0 ft dokładnie nad pasem, ustawiony na kurs pasa (np. ATL: 270). Po przyziemieniu toczy się prosto do końca pasa. Kropki wzdłuż pasa to tylko jego oznaczenie — nie ma osobnego pułapu progowego.',
     'LANDING: an aircraft bound for this field must descend to 0 ft exactly over the runway, aligned with the runway heading (ATL: 270). After touchdown it rolls straight to the far end. The dots along the strip are only its marking — there is no separate altitude threshold.'],
  'START: zatwierdzony rozkaz wysokości powyżej 0 rusza samolot z miejsca postoju wzdłuż pasa; oderwanie następuje na 125 ft zawsze prosto przed siebie. Rozkaz kursu wydany na ziemi wykona się dopiero w powietrzu, za lotniskiem.':
    ['START: zatwierdzony rozkaz wysokości powyżej 0 rusza samolot z miejsca postoju wzdłuż pasa; oderwanie następuje na 125 ft zawsze prosto przed siebie. Rozkaz kursu wydany na ziemi wykona się dopiero w powietrzu, za lotniskiem.',
     'TAKEOFF: a transmitted altitude order above 0 starts the aircraft rolling along the runway; liftoff is at 125 ft, always straight ahead. A heading ordered on the ground takes effect only airborne, beyond the airport.'],
  'OCENA: CP — obsłużony lot, EL — lądowanie awaryjne, EX/EE — złe wyjście z sektora, CR — kolizja, CF — konflikt.':
    ['OCENA: CP — obsłużony lot, EL — lądowanie awaryjne, EX/EE — złe wyjście z sektora, CR — kolizja, CF — konflikt.',
     'SCORING: CP — completed flight, EL — emergency landing, EX/EE — bad sector exit, CR — collision, CF — conflict.'],
  'DEMO': ['DEMO', 'DEMO'],
  'Wczytaj powtórkę z pliku': ['Wczytaj powtórkę z pliku', 'Load replay from file'],
  'Efekty dźwiękowe': ['Efekty dźwiękowe', 'Sound'],
  'Głośność': ['Głośność', 'Volume'],
  'Dźwięki interfejsu': ['Dźwięki interfejsu', 'UI sounds'],
  'Dźwięki radia': ['Dźwięki radia', 'Radio sounds'],
  'Dźwięki alarmów': ['Dźwięki alarmów', 'Alarm sounds'],
  'Test dźwięków': ['Test dźwięków', 'Test sounds'],
  'Pełny ekran': ['Pełny ekran', 'Fullscreen'],
  'Wstecz': ['Wstecz', 'Back'],
  'Ocena': ['Ocena', 'Evaluation'],
  'Zostałeś zwolniony': ['Zostałeś zwolniony', "You've been fired"],
  'Gratulacje — bez błędów': ['Gratulacje — bez błędów', 'Congratulations — no errors'],
  'Dobra robota': ['Dobra robota', 'Good work'],
  'Awans do GS': ['Awans do GS', 'Promoted to GS'],
  'Zmiana przerwana — bez rozliczenia': ['Zmiana przerwana — bez rozliczenia', 'Shift abandoned — no evaluation'],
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
  'Restart zmiany': ['Restart zmiany', 'Restart shift'],
  'Zwykły ekran': ['Zwykły ekran', 'Windowed screen'],
  'Kariera': ['Kariera', 'Career'],
  'Ranga': ['Ranga', 'Rank'],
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
