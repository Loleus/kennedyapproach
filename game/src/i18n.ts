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
  'OCENA: CP — obsłużony lot, EL — lądowanie awaryjne, EX/EE — złe wyjście z sektora, CR — kolizja, CF — konflikt, FP — opóźnienie. Premia końcowa = 100 × (CP − FP + 2 × EL). Zwolnienie dyscyplinarne: dowolna katastrofa lub złe wyjście, CF powyżej 1 minuty albo FP co najmniej 45 minut.':
    ['OCENA: CP — obsłużony lot, EL — lądowanie awaryjne, EX/EE — złe wyjście z sektora, CR — kolizja, CF — konflikt, FP — opóźnienie. Premia końcowa = 100 × (CP − FP + 2 × EL). Zwolnienie dyscyplinarne: dowolna katastrofa lub złe wyjście, CF powyżej 1 minuty albo FP co najmniej 45 minut.',
     'SCORING: CP — completed flight, EL — emergency landing, EX/EE — bad sector exit, CR — collision, CF — conflict, FP — delay. Final bonus = 100 x (CP - FP + 2 x EL). Dismissal: any crash or bad exit, CF over 1 minute, or FP of 45 minutes or more.'],
  'INSTRUKCJA PDF:': ['INSTRUKCJA PDF:', 'MANUAL PDF:'],
  'INSTRUKCJA SKRÓCONA PDF:': ['INSTRUKCJA SKRÓCONA PDF:', 'CONDENSED MANUAL PDF:'],
  'Kennedy_Approach_org_papers.pdf': ['Kennedy_Approach_org_papers.pdf', 'Kennedy_Approach_org_papers.pdf'],
  'Instructions_condensed.pdf': ['Instructions_condensed.pdf', 'Instructions_condensed.pdf'],
  'RUCH: skręt wynosi 45° na krok, a wznoszenie i opadanie 1000 ft na krok; samolot stopniowo dochodzi do rozkazanej wysokości i kursu.':
    ['RUCH: skręt wynosi 45° na krok, a wznoszenie i opadanie 1000 ft na krok; samolot stopniowo dochodzi do rozkazanej wysokości i kursu.',
     'MOTION: turns are 45 degrees per step, climb and descent 1000 ft per step; the aircraft gradually reaches the ordered heading and altitude.'],
  'KONFLIKT: dwa samoloty w powietrzu są w konflikcie, gdy różnica ich pozycji nie przekracza 46 px w poziomie i 23 px w pionie oraz różnica wysokości nie przekracza 937 ft. Praktycznie: trzymaj co najmniej 1000 ft różnicy wysokości albo dystans co najmniej ok. 3 mil (24 kroki jeden za drugim pod 45°). Czas konfliktu liczy się do wyniku (CF); dokładne pokrycie pozycji drugiego samolotu oznacza zderzenie (CR).':
    ['KONFLIKT: dwa samoloty w powietrzu są w konflikcie, gdy różnica ich pozycji nie przekracza 46 px w poziomie i 23 px w pionie oraz różnica wysokości nie przekracza 937 ft. Praktycznie: trzymaj co najmniej 1000 ft różnicy wysokości albo dystans co najmniej ok. 3 mil (24 kroki jeden za drugim pod 45°). Czas konfliktu liczy się do wyniku (CF); dokładne pokrycie pozycji drugiego samolotu oznacza zderzenie (CR).',
     'CONFLICT: two airborne aircraft are in conflict when their positions differ by no more than 46 px horizontally and 23 px vertically and their altitude differs by no more than 937 ft. In practice: keep at least 1000 ft of altitude difference, or a distance of about 3 miles (24 steps in trail at 45 degrees). Conflict time counts into the score (CF); exact overlap of the other aircraft position means a collision (CR).'],
  'TEREN: nad górami (DEN) utrzymuj co najmniej 4000 ft — niżej następuje katastrofa. Burze omijaj całkowicie: kontakt z chmurą burzową to katastrofa na każdej wysokości. Nad strefą zakazaną w Waszyngtonie (Kapitol, Biały Dom) nie wolno przelatywać na żadnej wysokości. Rzeki i zabudowa na mapie to sceneria — nie mają własnego pułapu.':
    ['TEREN: nad górami (DEN) utrzymuj co najmniej 4000 ft — niżej następuje katastrofa. Burze omijaj całkowicie: kontakt z chmurą burzową to katastrofa na każdej wysokości. Nad strefą zakazaną w Waszyngtonie (Kapitol, Biały Dom) nie wolno przelatywać na żadnej wysokości. Rzeki i zabudowa na mapie to sceneria — nie mają własnego pułapu.',
     'TERRAIN: over the mountains (DEN) maintain at least 4000 ft — lower means a crash. Avoid thunderstorms completely: contact with a storm cell is a crash at any height. Never overfly the Washington restricted zone (Capitol, White House) at any height. Rivers and buildings on the map are scenery — they have no altitude floor of their own.'],
  'OPÓŹNIENIA: każdy lot ma budżet 160 wizyt obsługi (ok. 320 s czasu gry; lekkie samoloty około dwukrotnie dłużej), liczony również podczas postoju na płycie. Po wygaśnięciu budżetu każda wizyta dolicza opóźnienie aż do zakończenia lotu; 30 jednostek to 1 minuta opóźnienia (FP). FP w wysokości 45 minut lub więcej oznacza zwolnienie.':
    ['OPÓŹNIENIA: każdy lot ma budżet 160 wizyt obsługi (ok. 320 s czasu gry; lekkie samoloty około dwukrotnie dłużej), liczony również podczas postoju na płycie. Po wygaśnięciu budżetu każda wizyta dolicza opóźnienie aż do zakończenia lotu; 30 jednostek to 1 minuta opóźnienia (FP). FP w wysokości 45 minut lub więcej oznacza zwolnienie.',
     'DELAYS: every flight has a budget of 160 service visits (about 320 s of game time; light aircraft about twice as long), counted also while parked. Once the budget expires, every visit adds delay until the flight completes; 30 units are 1 minute of delay (FP). An FP of 45 minutes or more means dismissal.'],
  'PALIWO: loty lądujące u Ciebie mają 15 minut paliwa od wejścia w sektor, pozostałe 60 minut. Przy mniej niż 8 minutach pilot zgłasza alarm paliwowy — sprowadź go wtedy na lądowanie na najbliższym lotnisku (lądowanie awaryjne EL); wypuszczenie go z sektora w alarmie obciąża wynik (EE).':
    ['PALIWO: loty lądujące u Ciebie mają 15 minut paliwa od wejścia w sektor, pozostałe 60 minut. Przy mniej niż 8 minutach pilot zgłasza alarm paliwowy — sprowadź go wtedy na lądowanie na najbliższym lotnisku (lądowanie awaryjne EL); wypuszczenie go z sektora w alarmie obciąża wynik (EE).',
     'FUEL: flights landing at your field have 15 minutes of fuel from entering the sector, all others 60 minutes. Below 8 minutes the pilot declares a fuel emergency — land him at the nearest airport (emergency landing EL); releasing him from the sector in emergency counts against you (EE).'],
  'WYJŚCIA: samolot, który nie ląduje na Twoim lotnisku, musi opuścić sektor przez punkt wyjściowy z planu lotu (fix), na wysokości 4000 ft. Złe wyjście EX i wyjście w alarmie EE obciążają ocenę.':
    ['WYJŚCIA: samolot, który nie ląduje na Twoim lotnisku, musi opuścić sektor przez punkt wyjściowy z planu lotu (fix), na wysokości 4000 ft. Złe wyjście EX i wyjście w alarmie EE obciążają ocenę.',
     'EXITS: an aircraft that does not land at your field must leave the sector through its flight-plan exit fix, at 4000 ft. A bad exit (EX) and an exit in emergency (EE) count against your evaluation.'],
  'OCZEKIWANIE: samolot, który ma lądować, sam krąży nad wieżą VOR, aż dostanie zgodę na lądowanie. Rozkaz HOLD (mocne przytrzymanie skrętu w bok lub klawisz H) każe maszynie krążyć w miejscu wydania rozkazu, dopóki nie dostanie nowego kursu.':
    ['OCZEKIWANIE: samolot, który ma lądować, sam krąży nad wieżą VOR, aż dostanie zgodę na lądowanie. Rozkaz HOLD (mocne przytrzymanie skrętu w bok lub klawisz H) każe maszynie krążyć w miejscu wydania rozkazu, dopóki nie dostanie nowego kursu.',
     'HOLDING: an aircraft due to land circles the VOR tower on its own until cleared to land. A HOLD order (a hard sustained turn input, or the H key) makes any aircraft circle at the point of the order until it receives a new heading.'],
  'LOTNISKA: ATL — płaski teren, dobra pogoda, sama komunikacja odrzutowa. DEN — góry i zła pogoda. FTW — bardzo duży ruch i lekkie samoloty z Love Field. DCA — strefa zakazana i wszystkie klasy prędkości. NYC — dwa lotniska i ciężki ruch tranzytowy.':
    ['LOTNISKA: ATL — płaski teren, dobra pogoda, sama komunikacja odrzutowa. DEN — góry i zła pogoda. FTW — bardzo duży ruch i lekkie samoloty z Love Field. DCA — strefa zakazana i wszystkie klasy prędkości. NYC — dwa lotniska i ciężki ruch tranzytowy.',
     'AIRPORTS: ATL — flat terrain, good weather, jets only. DEN — mountains and bad weather. FTW — very heavy traffic and light planes from Love Field. DCA — restricted zone and all speed classes. NYC — two airports and heavy through traffic.'],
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
