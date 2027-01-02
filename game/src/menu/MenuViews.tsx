import type { Dispatch, RefObject, SetStateAction } from 'react';
import { offerRange, SKILL_NAMES, gsOfRk, type EvalScreenData } from '../port/menus';
import { SHIFT_LEN_SEC } from '../port/sim';
import { CRT_PRESETS, CRT_COLOR_MODES, CRT_PALETTE_OPTIONS, SID_PROFILE_OPTIONS } from '../port/crt';
import { ToggleRow } from '../components/ToggleRow';
import { sid } from '../audio/sid';
import type { Settings } from '../app/settings';
import type { MenuView } from '../app/useMenuFlow';

type TFn = (phrase: string) => string;
type ClickFn = (fn: () => void) => () => void;

// shift length on the game clock (T% x 600 s): 10m, 40m, 2h10m, 1h20m, 50m
function fmtShiftLen(sec: number): string {
  const m = Math.round(sec / 60);
  return m >= 60 ? `${Math.floor(m / 60)}h${String(m % 60).padStart(2, '0')}m` : `${m}m`;
}

export interface OfferRow { ap1: number; code: string; name: string; skill: number }

export function MainView(p: {
  T: TFn; click: ClickFn;
  menuDrop: 'level' | 'airport' | null; setMenuDrop: Dispatch<SetStateAction<'level' | 'airport' | null>>;
  careerActive: boolean; rk: number; careerTotal: number;
  enterMenu: (mode: 'new' | 'continue' | 'keep') => void;
  offerSel: number; setOfferSel: Dispatch<SetStateAction<number>>;
  skillDigit: number; setSkillDigit: Dispatch<SetStateAction<number>>;
  offers: OfferRow[];
  startFromMenu: (ap1: number) => void;
  startShift: (idx: number, opts?: { demo?: boolean; seedByte?: number }) => void;
  previewSeed: number; beginIntro: () => void; switchMenuView: (v: MenuView) => void;
  menuTransition: (action: () => void, opts?: { swap?: boolean; closeWallpaper?: boolean; revealBoard?: boolean }) => void;
  fileRef: RefObject<HTMLInputElement>;
}) {
  const { T, click, menuDrop, setMenuDrop, careerActive, rk, careerTotal, enterMenu,
    offerSel, setOfferSel, skillDigit, setSkillDigit, offers, startFromMenu, startShift,
    previewSeed, beginIntro, switchMenuView, menuTransition, fileRef } = p;
  const pickSkill = (d: number) => {
    setSkillDigit(d);
    const { m1, m2 } = offerRange(d);
    setOfferSel((v) => Math.max(m1, Math.min(m2, v)));
    sid.move();
  };
  return (
  <div className={`wcard${menuDrop ? ' drop-open' : ''}`}>
    <div className="ka-logowrap">
      <a className="ka-ported" href="https://loleus.github.io/" target="_blank" rel="noreferrer">{T('Ported by LUKAMI (c)2026')}</a>
      <div className="ka-logocrop">
        <img className="ka-logo" src={`${import.meta.env.BASE_URL}logo-wordmark.png`} alt="Kennedy Approach" />
      </div>
    </div>
    <div className="wrow ka-pickrow">
      <div className="ka-pick">
        <div className="wgroupTitle">{T('Poziom')}</div>
        <div className="wsel menuSel">
          <button type="button" disabled={careerActive} aria-haspopup="listbox" aria-expanded={menuDrop === 'level'} className={`wselBtn ${menuDrop === 'level' ? 'open' : ''}`}
            onClick={click(() => setMenuDrop(menuDrop === 'level' ? null : 'level'))}>
            <span>{SKILL_NAMES[skillDigit - 1]}</span>
            <span aria-hidden="true">{menuDrop === 'level' ? '▲' : '▼'}</span>
          </button>
          {menuDrop === 'level' && (
            <div className="wlist" role="listbox" aria-label={T('Poziom')}>
              {[1, 2, 3, 4, 5].map((n) => (
                <button
                  key={n}
                  type="button"
                  role="option"
                  aria-selected={skillDigit === n}
                  ref={(el) => { if (el && skillDigit === n) { const lst = el.closest('.wlist') as HTMLElement | null; if (lst) lst.scrollTop = Math.max(0, el.offsetTop - 8); } }}
                  className={`wopt ${skillDigit === n ? 'sel' : ''}`}
                  onMouseEnter={() => { setSkillDigit(n); const r = offerRange(n); setOfferSel((v) => Math.max(r.m1, Math.min(r.m2, v))); }}
                  onClick={click(() => { pickSkill(n); setMenuDrop(null); })}
                >
                  <span className="ka-name">{SKILL_NAMES[n - 1]}</span>
                  <span className="ka-meta">{fmtShiftLen(SHIFT_LEN_SEC[n - 1])}</span>
                </button>
              ))}
            </div>
          )}
        </div>
      </div>
      <div className="ka-pick">
        <div className="wgroupTitle">{T('Lotnisko')}</div>
        <div className="wsel menuSel">
          <button type="button" aria-haspopup="listbox" aria-expanded={menuDrop === 'airport'} className={`wselBtn ${menuDrop === 'airport' ? 'open' : ''}`}
            onClick={click(() => setMenuDrop(menuDrop === 'airport' ? null : 'airport'))}>
            <span>{offers.find((o) => o.ap1 === offerSel)?.name ?? ''}</span>
            <span aria-hidden="true">{menuDrop === 'airport' ? '▲' : '▼'}</span>
          </button>
          {menuDrop === 'airport' && (
            <div className="wlist" role="listbox" aria-label={T('Lotnisko')}>
              {offers.map((o) => (
                <button
                  key={o.ap1}
                  type="button"
                  role="option"
                  aria-selected={offerSel === o.ap1}
                  ref={(el) => { if (el && offerSel === o.ap1) { const lst = el.closest('.wlist') as HTMLElement | null; if (lst) lst.scrollTop = Math.max(0, el.offsetTop - 8); } }}
                  className={`wopt ${offerSel === o.ap1 ? 'sel' : ''}`}
                  onMouseEnter={() => setOfferSel(o.ap1)}
                  onClick={click(() => { setOfferSel(o.ap1); setMenuDrop(null); })}
                >
                  <span className="ka-name">{o.name}</span>
                  <span className="ka-meta">{SKILL_NAMES[o.skill - 1]} &middot; {fmtShiftLen(SHIFT_LEN_SEC[o.skill - 1])}</span>
                </button>
              ))}
            </div>
          )}
        </div>
      </div>
    </div>

    <div className="wrow ka-btnrow">
      <button type="button" className="wbtn" onClick={click(() => { setMenuDrop(null); switchMenuView('graphics'); })}>{T('GRAFIKA')}</button>
      <button type="button" className="wbtn" onClick={click(() => { setMenuDrop(null); switchMenuView('rules'); })}>{T('ZASADY')}</button>
      <button type="button" className="wbtn" onClick={click(() => { setMenuDrop(null); switchMenuView('audio'); })}>{T('DŹWIĘK')}</button>
    </div>

    <div className="wrow ka-btnrow">
      <button type="button" className="wbtn" onClick={click(() => menuTransition(() => startShift(0, { demo: true, seedByte: offerSel === 1 ? previewSeed : undefined }), { closeWallpaper: true, revealBoard: true }))}>{T('DEMO')}</button>
      <button type="button" className="wbtn" onClick={click(() => fileRef.current?.click())}>{T('Wczytaj')}</button>
      <button type="button" className="wbtn" onClick={click(() => beginIntro())}>{T('INTRO')}</button>
    </div>

    <div className="wrow">
      <button type="button" className="wbtn ka-start" onClick={click(() => startFromMenu(offerSel))}>{careerActive ? <>{T('KONTYNUUJ')} · GS{gsOfRk(rk)} · ${careerTotal.toLocaleString()}</> : T('START')}</button>
    </div>
    {careerActive && (
      <button type="button" className="wbtn" onClick={click(() => enterMenu('new'))}>{T('Nowa gra')}</button>
    )}
  </div>
  );
}

export function RulesView(p: { T: TFn; click: ClickFn; switchMenuView: (v: MenuView) => void }) {
  const { T, click, switchMenuView } = p;
  // topic names ("CEL:", "STEROWANIE:" …) render bold (user order)
  const boldTopic = (text: string) => {
    const i = text.indexOf(': ');
    if (i <= 0 || i > 40) return text;
    return (<><strong>{text.slice(0, i + 1)}</strong>{text.slice(i + 1)}</>);
  };
  return (
  <div className="wcard">
    <div className="whead">
      <h1 style={{ flex: 1 }}>{T('ZASADY')}</h1>
      <div className="wheadBtns">
        <button type="button" className="wbtn small" onClick={click(() => switchMenuView('main'))}>X</button>
      </div>
    </div>
    <div className="ka-rules">
      <p className="wnote">{boldTopic(T('CEL: sprowadzaj samoloty na lądowanie i wypuszczaj odloty poza ekran. Obsłużone loty dają punkty; kolizje, złe wyjścia i długie konflikty je zabierają.'))}</p>
      <p className="wnote">{boldTopic(T('STEROWANIE: przytrzymaj mysz i przeciągnij, aby ustawić kurs i wysokość; zwolnienie wysyła rozkaz (słychać potwierdzenie). Klawisze: A/D lub strzałki — kurs, W/S — wysokość co 500 ft, Spacja — transmituj, Enter — kontakt, H — oczekiwanie w powietrzu, Backspace — wypuść poza ekran, Tab — następny samolot, F1 — pauza, Esc — koniec zmiany.'))}</p>
      <p className="wnote">{boldTopic(T('RUCH: skręt wynosi 45° na krok, a wznoszenie i opadanie 1000 ft na krok; samolot stopniowo dochodzi do rozkazanej wysokości i kursu.'))}</p>
      <p className="wnote">{boldTopic(T('KONFLIKT: dwa samoloty w powietrzu są w konflikcie, gdy różnica ich pozycji nie przekracza 46 px w poziomie i 23 px w pionie oraz różnica wysokości nie przekracza 937 ft. Praktycznie: trzymaj co najmniej 1000 ft różnicy wysokości albo dystans co najmniej ok. 3 mil (24 kroki jeden za drugim pod 45°). Czas konfliktu liczy się do wyniku (CF); dokładne pokrycie pozycji drugiego samolotu oznacza zderzenie (CR).'))}</p>
      <p className="wnote">{boldTopic(T('TEREN: góry (DEN) — wystarczą 4000 ft: to normalna wysokość wylotowa odlotów (wyjście z sektora zawsze na 4000 ft), więc przy standardowej wysokości pasmo górskie nie jest żadną przeszkodą. Katastrofa grozi dopiero przy zejściu poniżej 4000 ft w zachodnim pasie planszy DEN — pasmo biegnie wzdłuż zachodniej krawędzi na niemal całą jej wysokość, więc tam nie schodź poniżej 4000 ft. Burze omijaj poniżej 5000 ft: kontakt z chmurą burzową poniżej 5000 ft to katastrofa, na 5000 ft przelot jest bezpieczny. Nad strefą zakazaną w Waszyngtonie (Kapitol, Biały Dom) nie wolno przelatywać poniżej 5000 ft — tam zestrzelenie oznacza katastrofę (CR). Rzeki i zabudowa na mapie to sceneria — nie mają własnego pułapu.'))}</p>
      <p className="wnote">{boldTopic(T('BURZE: na części zmian przez planszę przesuwa się powoli na wschód pas burzowy w postaci dwóch chmur jedna nad drugą (na DCA pomarańczowych, na pozostałych lotniskach żółtych). Strefa niebezpieczna ma ok. 36×34 px. Wlot w burzę poniżej 5000 ft to katastrofa (CR); na 5000 ft i powyżej przelot jest bezpieczny — ruch wchodzący na 5000 ft przechodzi nad nią bez szkody. Burza po przejściu przez planszę znika; na kolejnych zmianach może się w ogóle nie pojawić. Omijaj ją albo przeleć nad nią na 5000 ft.'))}</p>
      <p className="wnote">{boldTopic(T('STREFA ZAKAZANA (tylko DCA): nad Białym Domem i Kapitolem — obszar zabudowy na wschód od pasa WSH, za zakrętem rzeki (ok. x226-254, y113-127) — obowiązuje całkowity zakaz lotów poniżej 5000 ft; przelot nad nią poniżej 5000 ft w grze oznacza zestrzelenie, czyli katastrofę (CR). Na 5000 ft (wysokość wejścia ruchu) przelot jest bezpieczny. Tuż obok wolno latać normalnie, zakaz dotyczy tylko samego obszaru zabudowy.'))}</p>
      <p className="wnote">{boldTopic(T('KORYTARZE: kropkowane linie to preferowane trasy przylotów i odlotów, nie obowiązkowe pasy ruchu — każdemu samolotowi wolno lecieć dowolną trasą, którą nadasz, także obok korytarza. Jedyne ograniczenia: wylot ze strefy przez właściwy fix na 4000 ft, separacja od innych maszyn, pułapy terenu (DEN), strefa zakazana (DCA), burze i paliwo. Lot obok korytarza, niżej lub wyżej niż sąsiedzi, nie jest sam w sobie karany.'))}</p>
      <p className="wnote">{boldTopic(T('LĄDOWANIE: samolot lecący na to lotnisko musi zejść do 0 ft dokładnie nad pasem, ustawiony na kurs pasa (np. ATL: 270). Po przyziemieniu toczy się prosto do końca pasa. Kropki wzdłuż pasa to tylko jego oznaczenie — nie ma osobnego pułapu progowego. Po komendzie CLEAR (Enter) albo rozkazie zejścia do 0 ft samolot jest już na podejściu: nie da się go ponownie wznieść — zostaje tylko skręt, aż do przyziemienia.'))}</p>
      <p className="wnote">{boldTopic(T('START: zatwierdzony rozkaz wysokości powyżej 0 rusza samolot z miejsca postoju wzdłuż pasa; oderwanie następuje na 125 ft zawsze prosto przed siebie. Rozkaz kursu wydany na ziemi wykona się dopiero w powietrzu, za lotniskiem.'))}</p>
      <p className="wnote">{boldTopic(T('OPÓŹNIENIA: każdy lot ma budżet 160 wizyt obsługi (ok. 320 s czasu gry; lekkie samoloty około dwukrotnie dłużej), liczony również podczas postoju na płycie. Po wygaśnięciu budżetu każda wizyta dolicza opóźnienie aż do zakończenia lotu; 30 jednostek to 1 minuta opóźnienia (FP). FP w wysokości 45 minut lub więcej oznacza zwolnienie.'))}</p>
      <p className="wnote">{boldTopic(T('PALIWO: loty lądujące u Ciebie mają 15 minut paliwa od wejścia w sektor, pozostałe 60 minut. Przy mniej niż 8 minutach pilot zgłasza alarm paliwowy — sprowadź go wtedy na lądowanie na najbliższym lotnisku (lądowanie awaryjne EL); wypuszczenie go z sektora w alarmie obciąża wynik (EE).'))}</p>
      <p className="wnote">{boldTopic(T('WYJŚCIA: samolot, który nie ląduje na Twoim lotnisku, musi opuścić sektor przez punkt wyjściowy z planu lotu (fix), na wysokości 4000 ft. Złe wyjście EX i wyjście w alarmie EE obciążają ocenę.'))}</p>
      <p className="wnote">{boldTopic(T('OCZEKIWANIE: samolot, który ma lądować, sam krąży nad wieżą VOR, aż dostanie zgodę na lądowanie. Rozkaz HOLD (mocne przytrzymanie skrętu w bok lub klawisz H) każe maszynie krążyć w miejscu wydania rozkazu, dopóki nie dostanie nowego kursu.'))}</p>
      <p className="wnote">{boldTopic(T('LOTNISKA: ATL — płaski teren, dobra pogoda, sama komunikacja odrzutowa; pas poziomy, lądowanie na zachód (270°). DEN — góry i zła pogoda; pas pionowy, lądowanie na północ (0°). FTW — bardzo duży ruch: DFW (pas poziomy, 270°) i Love Field DAL (pas poziomy, lądowanie na wschód 90°) z lekkimi samolotami. DCA — dwa pola: National (gate 10, pas poziomy (84,100), lądowanie na zachód 270°) oraz WSH/Dulles (gate 11, pas pionowy (228,140), lądowanie na północ 0°); wszystkie klasy prędkości. NYC — dwa lotniska: JFK (gate 10, poziomy, 270°) i LaGuardia (gate 11, pas ukośny NE, 45°); ciężki ruch tranzytowy.'))}</p>
      <p className="wnote">{boldTopic(T('OCENA: CP — obsłużony lot, EL — lądowanie awaryjne, EX/EE — złe wyjście z sektora, CR — kolizja, CF — konflikt, FP — opóźnienie. Premia końcowa = 100 × (CP − FP + 2 × EL). Zwolnienie dyscyplinarne: dowolna katastrofa lub złe wyjście, CF powyżej 1 minuty albo FP co najmniej 45 minut.'))}</p>
      <p className="wnote"><strong>{T('INSTRUKCJA PDF:')}</strong> <a href="https://drive.google.com/uc?export=download&id=1uE5LkBCQ_tdHGLwhJTOJ23BO4y4Uq3Mw" target="_blank" rel="noreferrer">{T('Kennedy_Approach_org_papers.pdf')}</a></p>
      <p className="wnote"><strong>{T('INSTRUKCJA SKRÓCONA PDF:')}</strong> <a href="https://drive.google.com/uc?export=download&id=1PZagVp2j_BLBpIvBQa68Yv0QLKN4dSJ4" target="_blank" rel="noreferrer">{T('Instructions_condensed.pdf')}</a></p>
    </div>
  </div>
  );
}

export function AudioView(p: {
  T: TFn; click: ClickFn; switchMenuView: (v: MenuView) => void;
  settings: Settings; updateSettings: (patch: Partial<Settings>) => void;
}) {
  const { T, click, switchMenuView, settings, updateSettings } = p;
  return (
  <div className="wcard">
    <div className="whead">
      <h1 style={{ flex: 1 }}>AUDIO</h1>
      <div className="wheadBtns">
        <button type="button" className="wbtn small" onClick={click(() => switchMenuView('main'))}>X</button>
      </div>
    </div>
    <ToggleRow language={settings.language} label={T('Efekty dźwiękowe')} value={!settings.muted}
      onChange={(v) => updateSettings({ muted: !v })} />
    <div className="ka-sliderrow">
      <span className="ka-rowlabel">{T('Głośność')}</span>
      <input
        type="range"
        min={0}
        max={100}
        value={Math.round(settings.volume * 100)}
        onChange={(e) => updateSettings({ volume: parseInt(e.target.value, 10) / 100 })}
      />
      <span className="ka-valuetext">{Math.round(settings.volume * 100)}%</span>
    </div>
    <ToggleRow language={settings.language} label={T('Dźwięki interfejsu')} value={settings.uiSounds}
      onChange={(v) => updateSettings({ uiSounds: v })} />
    <ToggleRow language={settings.language} label={T('Dźwięki radia')} value={settings.radioSounds}
      onChange={(v) => updateSettings({ radioSounds: v })} />
    <ToggleRow language={settings.language} label={T('Dźwięki alarmów')} value={settings.gameSounds}
      onChange={(v) => updateSettings({ gameSounds: v })} />
    <div className="wrow" role="group" aria-label="MOS chip model" style={{ marginTop: 8 }}>
      {SID_PROFILE_OPTIONS.map((o) => (
        <button
          key={o.id}
          type="button"
          className={`wbtn ${settings.sidProfile === o.id ? 'on-green' : 'muted'}`}
          style={{ flex: 1 }}
          aria-pressed={settings.sidProfile === o.id}
          onClick={click(() => updateSettings({ sidProfile: o.id }))}
        >
          {o.label}
        </button>
      ))}
    </div>
    <div className="wrow" style={{ marginTop: 8 }}>
      <button type="button" className="wbtn" style={{ flex: 1 }}
        onClick={click(() => {
          sid.confirm();
          window.setTimeout(() => sid.radio(), 280);
          window.setTimeout(() => sid.conflict(), 560);
        })}>
        {T('Test dźwięków')}
      </button>
    </div>
  </div>
  );
}

export function GraphicsView(p: {
  T: TFn; click: ClickFn; switchMenuView: (v: MenuView) => void;
  settings: Settings; updateSettings: (patch: Partial<Settings>) => void;
  isFs: boolean; toggleFullscreen: () => void;
}) {
  const { T, click, switchMenuView, settings, updateSettings, isFs, toggleFullscreen } = p;
  return (
  <div className="wcard">
    <div className="whead">
      <h1 style={{ flex: 1 }}>{T('GRAFIKA')}</h1>
      <div className="wheadBtns">
        <button type="button" className="wbtn small" onClick={click(() => { switchMenuView('main'); })}>X</button>
      </div>
    </div>
    <ToggleRow language={settings.language} label={T('Pełny ekran')} value={isFs}
      onChange={(v) => { if (v !== isFs) toggleFullscreen(); }} />
    <div className="wrow" role="group" aria-label="C64 PALETTE" style={{ marginTop: 8 }}>
      {CRT_PALETTE_OPTIONS.map((o) => (
        <button
          key={o.id}
          type="button"
          className={`wbtn ${settings.crtPalette === o.id ? 'on-green' : 'muted'}`}
          style={{ flex: 1 }}
          aria-pressed={settings.crtPalette === o.id}
          onClick={click(() => updateSettings({ crtPalette: o.id }))}
        >
          <span aria-hidden="true">{settings.crtPalette === o.id ? '\u2713' : ''}</span>{o.label}
        </button>
      ))}
    </div>
    <ToggleRow language={settings.language} label={T('CRT RASTER SHADER')} value={settings.crtEnabled}
      onChange={(v) => updateSettings({ crtEnabled: v })} />
    {settings.crtEnabled && (
      <>
        <ToggleRow language={settings.language} label={T('ANTIALIASING')} value={settings.crtAntialiasing}
          onChange={(v) => updateSettings({ crtAntialiasing: v })} />
        <div className="ka-sliderrow">
          <span className="ka-rowlabel">{T('RASTER WIDTH')}</span>
          <input type="range" min={0.5} max={2.5} step={0.1} value={settings.crtRasterWidth}
            onChange={(e) => updateSettings({ crtRasterWidth: Number(e.target.value) })} />
          <span className="ka-valuetext">{settings.crtRasterWidth.toFixed(1)}×</span>
        </div>
        <div className="ka-sliderrow">
          <span className="ka-rowlabel">{T('CRT INTENSITY')}</span>
          <input type="range" min={0} max={1} step={0.05} value={settings.crtIntensity}
            onChange={(e) => updateSettings({ crtIntensity: Number(e.target.value) })} />
          <span className="ka-valuetext">{Math.round(settings.crtIntensity * 100)}%</span>
        </div>
        <div className="wrow" role="group" aria-label="DISPLAY COLOR" style={{ marginTop: 8 }}>
          {CRT_COLOR_MODES.map((m) => (
            <button
              key={m.id}
              type="button"
              className={`wbtn ${settings.crtColorMode === m.id ? 'on-green' : 'muted'}`}
              style={{ flex: 1 }}
              aria-pressed={settings.crtColorMode === m.id}
              onClick={click(() => updateSettings({ crtColorMode: m.id, ...CRT_PRESETS[m.id] }))}
            >
              {T(m.id === 'bw' ? 'CZARNO-BIAŁY' : m.id === 'mono' ? 'ZIELONY' : 'KOLOR')}
            </button>
          ))}
        </div>
      </>
    )}
  </div>
  );
}

export function EvalCard(p: {
  T: TFn; click: ClickFn; ev: EvalScreenData; evVerdictText: string;
  evalSel: number; setEvalSel: Dispatch<SetStateAction<number>>;
  evalActivate: (idx: number) => void;
}) {
  const { T, click, ev, evVerdictText, evalSel, setEvalSel, evalActivate } = p;
  return (
  <div className="wcard">
    <h1>{T('Ocena')}</h1>
    <div className="ka-verdict">{evVerdictText}</div>
    {ev.promotedToRk !== null && (
      <div className="ka-verdict sub">{T('Awans do GS')}{gsOfRk(ev.promotedToRk)}</div>
    )}
    <div className="ka-stats">
      {ev.crashes > 0 && <div><span>{T('Katastrofy')}</span><b>{ev.crashes}</b></div>}
      {ev.badExits > 0 && <div><span>{T('Błędne wyjścia')}</span><b>{ev.badExits}</b></div>}
      {ev.emergExits > 0 && <div><span>{T('Wyjścia z awarią')}</span><b>{ev.emergExits}</b></div>}
      {ev.conflictMinInt > 0 && <div><span>{T('Minuty konfliktów')}</span><b>{ev.conflictMinInt}</b></div>}
      {ev.delayMinInt > 0 && <div><span>{T('Minuty opóźnień')}</span><b>{ev.delayMinInt}</b></div>}
      {ev.completions > 0 && <div><span>{T('Obsłużone loty')}</span><b>{ev.completions}</b></div>}
      {ev.emergLandings > 0 && <div><span>{T('Lądowania awaryjne')}</span><b>{ev.emergLandings}</b></div>}
      {!ev.fired && !ev.abandoned && <div><span>{T('Pensja')}</span><b>${ev.salaryMo.toLocaleString()}</b></div>}
      {!ev.fired && !ev.abandoned && <div><span>{T('Premia')}</span><b>${ev.bonus.toLocaleString()}</b></div>}
      <div><span>{T('Suma kariery')}</span><b>${ev.careerTotal.toLocaleString()}</b></div>
    </div>
    <div className="wrows">
      <button type="button" className={`wopt ${evalSel === 1 ? 'sel' : ''}`}
        onMouseEnter={() => setEvalSel(1)} onClick={click(() => evalActivate(1))}>
        <span className="ka-name">{ev.continueCareer ? T('Kontynuuj karierę') : T('Nowa gra')}</span>
      </button>
      <button type="button" className={`wopt ${evalSel === 2 ? 'sel' : ''}`}
        onMouseEnter={() => setEvalSel(2)} onClick={click(() => evalActivate(2))}>
        <span className="ka-name">{T('Natychmiastowa powtórka')}</span>
      </button>
      <button type="button" className={`wopt ${evalSel === 3 ? 'sel' : ''}`}
        onMouseEnter={() => setEvalSel(3)} onClick={click(() => evalActivate(3))}>
        <span className="ka-name">{T('Zapisz powtórkę')}</span>
      </button>
      {ev.continueCareer && (
        <button type="button" className={`wopt ${evalSel === 4 ? 'sel' : ''}`}
          onMouseEnter={() => setEvalSel(4)} onClick={click(() => evalActivate(4))}>
          <span className="ka-name">{T('Restart całej gry')}</span>
        </button>
      )}
    </div>
  </div>
  );
}
