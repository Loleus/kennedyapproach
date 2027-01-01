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
  'KONTYNUUJ': ['KONTYNUUJ', 'CONTINUE'],
  'Ported by LUKAMI (c)2026': ['Ported by LUKAMI (c)2026', 'Ported by LUKAMI (c)2026'],
  'ZASADY': ['ZASADY', 'RULES'],
  'CEL: sprowadzaj samoloty na lądowanie i wypuszczaj odloty poza ekran. Obsłużone loty dają punkty; kolizje, złe wyjścia i długie konflikty je zabierają.':
    ['CEL: sprowadzaj samoloty na lądowanie i wypuszczaj odloty poza ekran. Obsłużone loty dają punkty; kolizje, złe wyjścia i długie konflikty je zabierają.',
     'GOAL: bring aircraft in to land and release departures off the scope. Completed flights earn points; collisions, bad exits and long conflicts lose them.'],
  'STEROWANIE: przytrzymaj mysz i przeciągnij, aby ustawić kurs i wysokość; zwolnienie wysyła rozkaz (słychać potwierdzenie). Klawisze: A/D lub strzałki — kurs, W/S — wysokość co 500 ft, Spacja — transmituj, Enter — kontakt, H — oczekiwanie w powietrzu, Backspace — wypuść poza ekran, Tab — następny samolot, F1 — pauza, Esc — koniec zmiany.':
    ['STEROWANIE: przytrzymaj mysz i przeciągnij, aby ustawić kurs i wysokość; zwolnienie wysyła rozkaz (słychać potwierdzenie). Klawisze: A/D lub strzałki — kurs, W/S — wysokość co 500 ft, Spacja — transmituj, Enter — kontakt, H — oczekiwanie w powietrzu, Backspace — wypuść poza ekran, Tab — następny samolot, F1 — pauza, Esc — koniec zmiany.',
     'CONTROLS: hold the mouse and drag to set heading and altitude; releasing transmits the order (with a voice confirmation). Keys: A/D or arrows — heading, W/S — altitude in 500 ft steps, Space — transmit, Enter — contact, H — hold, Backspace — release off-scope, Tab — next aircraft, F1 — pause, Esc — end shift.'],
  'LĄDOWANIE: samolot lecący na to lotnisko musi zejść do 0 ft dokładnie nad pasem, ustawiony na kurs pasa (np. ATL: 270). Po przyziemieniu toczy się prosto do końca pasa. Kropki wzdłuż pasa to tylko jego oznaczenie — nie ma osobnego pułapu progowego. Rozkaz zejścia do 0 ft to tylko zwykły rozkaz wysokości: samolot schodzi do samej ziemi, ale dopóki nie przyziemi, w każdej chwili można wydać inny rozkaz wysokości (odejście na drugi krąg jest zawsze możliwe).':
    ['LĄDOWANIE: samolot lecący na to lotnisko musi zejść do 0 ft dokładnie nad pasem, ustawiony na kurs pasa (np. ATL: 270). Po przyziemieniu toczy się prosto do końca pasa. Kropki wzdłuż pasa to tylko jego oznaczenie — nie ma osobnego pułapu progowego. Rozkaz zejścia do 0 ft to tylko zwykły rozkaz wysokości: samolot schodzi do samej ziemi, ale dopóki nie przyziemi, w każdej chwili można wydać inny rozkaz wysokości (odejście na drugi krąg jest zawsze możliwe).',
     'LANDING: an aircraft bound for this field must descend to 0 ft exactly over the runway, aligned with the runway heading (ATL: 270). After touchdown it rolls straight to the far end. The dots along the strip are only its marking — there is no separate altitude threshold. A descend-to-0 order is only a plain altitude order: the aircraft descends all the way down, but until touchdown a different altitude order can be given at any time (a go-around is always possible).'],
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
  'TEREN: góry (DEN) — wystarczą 4000 ft: to normalna wysokość wylotowa odlotów (wyjście z sektora zawsze na 4000 ft), więc przy standardowej wysokości pasmo górskie nie jest żadną przeszkodą. Katastrofa grozi dopiero przy zejściu poniżej 4000 ft w zachodnim pasie planszy DEN — pasmo biegnie wzdłuż zachodniej krawędzi na niemal całą jej wysokość, więc tam nie schodź poniżej 4000 ft. Burze omijaj poniżej 5000 ft: kontakt z chmurą burzową poniżej 5000 ft to katastrofa, na 5000 ft przelot jest bezpieczny. Nad strefą zakazaną w Waszyngtonie (Kapitol, Biały Dom) nie wolno przelatywać poniżej 5000 ft — tam zestrzelenie oznacza katastrofę (CR). Rzeki i zabudowa na mapie to sceneria — nie mają własnego pułapu.':
    ['TEREN: góry (DEN) — wystarczą 4000 ft: to normalna wysokość wylotowa odlotów (wyjście z sektora zawsze na 4000 ft), więc przy standardowej wysokości pasmo górskie nie jest żadną przeszkodą. Katastrofa grozi dopiero przy zejściu poniżej 4000 ft w zachodnim pasie planszy DEN — pasmo biegnie wzdłuż zachodniej krawędzi na niemal całą jej wysokość, więc tam nie schodź poniżej 4000 ft. Burze omijaj poniżej 5000 ft: kontakt z chmurą burzową poniżej 5000 ft to katastrofa, na 5000 ft przelot jest bezpieczny. Nad strefą zakazaną w Waszyngtonie (Kapitol, Biały Dom) nie wolno przelatywać poniżej 5000 ft — tam zestrzelenie oznacza katastrofę (CR). Rzeki i zabudowa na mapie to sceneria — nie mają własnego pułapu.',
     'TERRAIN: mountains (DEN) — 4000 ft is enough: it is the normal departure (exit) altitude (sector exit is always at 4000 ft), so at standard altitude the range is no obstacle at all. A crash threatens only when descending below 4000 ft in the western band of the DEN board — the range runs along the western edge over almost its full height, so never descend below 4000 ft there. Avoid thunderstorms below 5000 ft: contact with a storm cell below 5000 ft is a crash; at 5000 ft the overflight is safe. Never overfly the Washington restricted zone (Capitol, White House) below 5000 ft — there, being shot down means a crash (CR). Rivers and buildings on the map are scenery — they have no altitude floor of their own.'],
  'BURZE: na części zmian przez planszę przesuwa się powoli na wschód pas burzowy w postaci dwóch chmur jedna nad drugą (na DCA pomarańczowych, na pozostałych lotniskach żółtych). Strefa niebezpieczna ma ok. 36×34 px. Wlot w burzę poniżej 5000 ft to katastrofa (CR); na 5000 ft i powyżej przelot jest bezpieczny — ruch wchodzący na 5000 ft przechodzi nad nią bez szkody. Burza po przejściu przez planszę znika; na kolejnych zmianach może się w ogóle nie pojawić. Omijaj ją albo przeleć nad nią na 5000 ft.':
    ['BURZE: na części zmian przez planszę przesuwa się powoli na wschód pas burzowy w postaci dwóch chmur jedna nad drugą (na DCA pomarańczowych, na pozostałych lotniskach żółtych). Strefa niebezpieczna ma ok. 36×34 px. Wlot w burzę poniżej 5000 ft to katastrofa (CR); na 5000 ft i powyżej przelot jest bezpieczny — ruch wchodzący na 5000 ft przechodzi nad nią bez szkody. Burza po przejściu przez planszę znika; na kolejnych zmianach może się w ogóle nie pojawić. Omijaj ją albo przeleć nad nią na 5000 ft.',
     'STORMS: on some shifts a storm band drifts slowly east across the board as two cloud cells one above the other (orange at DCA, yellow at the other airports). The dangerous zone is about 36x34 px. Entering the storm below 5000 ft is a crash (CR); at 5000 ft and above the overflight is safe — traffic entering at 5000 ft passes over it unharmed. The storm vanishes after crossing the board; on later shifts it may not appear at all. Avoid it, or cross over it at 5000 ft.'],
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
  'LOTNISKA: ATL — płaski teren, dobra pogoda, sama komunikacja odrzutowa; pas poziomy, lądowanie na zachód (270°). DEN — góry i zła pogoda; pas pionowy, lądowanie na północ (0°). FTW — bardzo duży ruch: DFW (pas poziomy, 270°) i Love Field DAL (pas poziomy, lądowanie na wschód 90°) z lekkimi samolotami. DCA — dwa pola: National (gate 10, pas poziomy (84,100), lądowanie na zachód 270°) oraz WSH/Dulles (gate 11, pas pionowy (228,140), lądowanie na północ 0°); wszystkie klasy prędkości. NYC — dwa lotniska: JFK (gate 10, poziomy, 270°) i LaGuardia (gate 11, pas ukośny NE, 45°); ciężki ruch tranzytowy.':
    ['LOTNISKA: ATL — płaski teren, dobra pogoda, sama komunikacja odrzutowa; pas poziomy, lądowanie na zachód (270°). DEN — góry i zła pogoda; pas pionowy, lądowanie na północ (0°). FTW — bardzo duży ruch: DFW (pas poziomy, 270°) i Love Field DAL (pas poziomy, lądowanie na wschód 90°) z lekkimi samolotami. DCA — dwa pola: National (gate 10, pas poziomy (84,100), lądowanie na zachód 270°) oraz WSH/Dulles (gate 11, pas pionowy (228,140), lądowanie na północ 0°); wszystkie klasy prędkości. NYC — dwa lotniska: JFK (gate 10, poziomy, 270°) i LaGuardia (gate 11, pas ukośny NE, 45°); ciężki ruch tranzytowy.',
     'AIRPORTS: ATL — flat terrain, good weather, jets only; horizontal strip, landing westbound (270 deg). DEN — mountains and bad weather; vertical strip, landing northbound (0 deg). FTW — very heavy traffic: DFW (horizontal strip, 270 deg) and Love Field DAL (horizontal strip, eastbound landing 90 deg) with light planes. DCA — two fields: National (gate 10, horizontal strip (84,100), westbound landing 270 deg) and WSH/Dulles (gate 11, vertical strip (228,140), northbound landing 0 deg); all speed classes. NYC — two airports: JFK (gate 10, horizontal, 270 deg) and LaGuardia (gate 11, diagonal NE strip, 45 deg); heavy through traffic.'],
  'STREFA ZAKAZANA (tylko DCA): nad Białym Domem i Kapitolem — obszar zabudowy na wschód od pasa WSH, za zakrętem rzeki (ok. x226-254, y113-127) — obowiązuje całkowity zakaz lotów poniżej 5000 ft; przelot nad nią poniżej 5000 ft w grze oznacza zestrzelenie, czyli katastrofę (CR). Na 5000 ft (wysokość wejścia ruchu) przelot jest bezpieczny. Tuż obok wolno latać normalnie, zakaz dotyczy tylko samego obszaru zabudowy.':
    ['STREFA ZAKAZANA (tylko DCA): nad Białym Domem i Kapitolem — obszar zabudowy na wschód od pasa WSH, za zakrętem rzeki (ok. x226-254, y113-127) — obowiązuje całkowity zakaz lotów poniżej 5000 ft; przelot nad nią poniżej 5000 ft w grze oznacza zestrzelenie, czyli katastrofę (CR). Na 5000 ft (wysokość wejścia ruchu) przelot jest bezpieczny. Tuż obok wolno latać normalnie, zakaz dotyczy tylko samego obszaru zabudowy.',
     'RESTRICTED ZONE (DCA only): over the White House and Capitol — the built-up area east of the WSH strip, beyond the river bend (approx. x226-254, y113-127) — all flight below 5000 ft is prohibited; overflying it below 5000 ft means being shot down, i.e. a crash (CR). At 5000 ft (the traffic entry altitude) the overflight is safe. Just beside it you may fly normally; the prohibition covers only the built-up area itself.'],
  'KORYTARZE: kropkowane linie to preferowane trasy przylotów i odlotów, nie obowiązkowe pasy ruchu — każdemu samolotowi wolno lecieć dowolną trasą, którą nadasz, także obok korytarza. Jedyne ograniczenia: wylot ze strefy przez właściwy fix na 4000 ft, separacja od innych maszyn, pułapy terenu (DEN), strefa zakazana (DCA), burze i paliwo. Lot obok korytarza, niżej lub wyżej niż sąsiedzi, nie jest sam w sobie karany.':
    ['KORYTARZE: kropkowane linie to preferowane trasy przylotów i odlotów, nie obowiązkowe pasy ruchu — każdemu samolotowi wolno lecieć dowolną trasą, którą nadasz, także obok korytarza. Jedyne ograniczenia: wylot ze strefy przez właściwy fix na 4000 ft, separacja od innych maszyn, pułapy terenu (DEN), strefa zakazana (DCA), burze i paliwo. Lot obok korytarza, niżej lub wyżej niż sąsiedzi, nie jest sam w sobie karany.',
     'CORRIDORS: the dotted lines are the preferred arrival and departure routes, not mandatory lanes — every aircraft may fly any route you assign, including beside a corridor. The only restrictions are: exiting the sector through the correct fix at 4000 ft, separation from other traffic, terrain floors (DEN), the restricted zone (DCA), storms and fuel. Flying beside a corridor, lower or higher than neighbours, is not penalised by itself.'],
  'DEMO': ['DEMO', 'DEMO'],
  'INTRO': ['INTRO', 'INTRO'],
  'Wczytaj': ['Wczytaj', 'Load'],
  'Efekty dźwiękowe': ['Efekty dźwiękowe', 'Sound'],
  'Głośność': ['Głośność', 'Volume'],
  'Dźwięki interfejsu': ['Dźwięki interfejsu', 'UI sounds'],
  'Dźwięki radia': ['Dźwięki radia', 'Radio sounds'],
  'Dźwięki alarmów': ['Dźwięki alarmów', 'Alarm sounds'],
  'Test dźwięków': ['Test dźwięków', 'Test sounds'],
  'Pełny ekran': ['Pełny ekran', 'Fullscreen'],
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
