(() => {
  'use strict';

  const I18N = {
    de: {
      docTitle: 'Schwimm-App für die Venu 4 – interaktive Vorschau',
      brand: 'Schwimm-App',
      heroTitle: 'Schwimm-App für die Venu 4',
      heroSub: 'Bahn, Zeit, Restziel und Puls auf einen Blick – bedient mit zwei Tasten, ohne Touchscreen. Probiere die Uhr direkt hier aus.',
      ctaPrimary: 'Release herunterladen',
      ctaSecondary: 'Quellcode auf GitHub',
      deviceLabel: 'Uhrgröße',
      reopen: 'Erneut öffnen',
      keyboardHint: 'Tastatur: Uhr oder Seitentaste fokussieren, dann ↑ oben, ↓ oder Esc unten, Enter für die fokussierte Taste.',
      previewNote: 'Interaktive Vorschau – Schriften und Darstellung sind angenähert, die echte Uhr kann abweichen.',
      howTitle: 'So funktioniert die Bedienung',
      howIntro: 'Im Wasser ist der Touchscreen aus – alles läuft über die obere und untere Taste an der rechten Gehäuseseite.',
      howTopTitle: 'Obere Taste',
      howTopText: 'Startet das Schwimmen, wechselt Einstellungswerte und führt zurück zum Start.',
      howBottomTitle: 'Untere Taste',
      howBottomText: 'Öffnet die Einstellungen, blättert weiter, beendet die App und stoppt das Schwimmen.',
      screensTitle: 'Bildschirme',
      screensIntro: 'Vier Ansichten, direkt anwählbar. Die Uhr springt an die passende Stelle.',
      jumpStartTitle: 'Start',
      jumpStartDesc: 'Titel, START und beide Tastenhinweise.',
      jumpSettingsTitle: 'Einstellungen',
      jumpSettingsDesc: 'Sieben Seiten, eine Einstellung pro Seite.',
      jumpDoneTitle: 'Fertig',
      jumpDoneDesc: 'Nach Seite 7/7: zurück oder App beenden.',
      jumpSwimTitle: 'Schwimmen',
      jumpSwimDesc: 'Bahn, Zeit, Restziel und Puls mit simulierten Werten.',
      detailsTitle: 'Design-Details',
      coloursTitle: 'Farben',
      swatchWhiteName: 'Weiß',
      swatchWhiteRole: 'Titel, Bahnnummer',
      swatchGrayName: 'Hellgrau',
      swatchGrayRole: 'Hinweise, BAHN, PULS',
      swatchYellowName: 'Gelb',
      swatchYellowRole: 'Zeit, Einstellungswert',
      swatchGreenName: 'Grün',
      swatchGreenRole: 'START, FERTIG, Restziel',
      swatchOrangeName: 'Orange',
      swatchOrangeRole: 'Puls',
      coloursNote: 'Reines Schwarz spart auf AMOLED Strom; jede Farbe hat genau eine Aufgabe.',
      typeTitle: 'Schrift',
      typeHintMeta: 'Hinweis · 4.6 % · 500',
      typeLabelMeta: 'Beschriftung · 5.5 % · 600',
      typeMediumMeta: 'Mittel · 8 % · 600',
      typeLargeMeta: 'Groß · 11.5 % · 700',
      typeLapMeta: 'Bahnnummer · 26 % · 700',
      specimenHint: 'oben: Start',
      specimenLabel: 'Einstellung 1/7',
      specimenMedium: 'Schwimm-App',
      specimenLarge: 'START',
      specimenLap: '999',
      typeNote: 'Schriften und Darstellung sind angenähert.',
      gridTitle: 'Raster',
      gridNote: 'Alle Texte sind horizontal zentriert; ihre Mitte sitzt auf der angegebenen Höhe in Prozent der Displayhöhe.',
      gridStart: 'Start',
      gridSettings: 'Einstellungen',
      gridDone: 'Fertig',
      gridSwim: 'Schwimmen',
      devicesTitle: 'Geräte',
      devicesNote: 'Gleiches Prozentraster auf beiden; die Vorschau skaliert die Fläche 1 : 0,90.',
      featuresTitle: 'Features & Grenzen',
      feat1t: 'Vorhersage-Vibration',
      feat1d: 'Vibriert kurz vor dem erwarteten Anschlag; Vorlauf und Muster sind einstellbar.',
      feat2t: 'Puls-Alarm mit Hysterese',
      feat2d: 'Vibriert einmal über der Schwelle statt dauerhaft; die Hysterese verhindert Flattern.',
      feat3t: 'Einstellungen an der Uhr',
      feat3d: 'Sieben Werte, direkt an der Uhr geändert und lokal gespeichert.',
      feat4t: '20 Unit-Tests',
      feat4d: '10 für die Vorhersage, 10 für den Puls-Alarm.',
      feat5t: 'Wasser-Test offen',
      feat5d: 'Der Test auf der echten Venu 4 im Wasser steht noch aus.',
      footerDisclaimer: 'Inoffizielles Hobby- und PoC-Projekt, kein Produkt von Garmin. Garmin, Venu und Connect IQ sind Marken von Garmin Ltd. bzw. seinen Tochtergesellschaften.',
      footerPreview: 'Interaktive Design-Vorschau: Schriften und Darstellung sind angenähert, die echte Uhr kann abweichen.'
    },
    en: {
      docTitle: 'Swim app for the Venu 4 – interactive preview',
      brand: 'Swim App',
      heroTitle: 'Swim app for the Venu 4',
      heroSub: 'Lap, time, remaining target and pulse at a glance – controlled with two buttons, no touchscreen. Try the watch right here.',
      ctaPrimary: 'Download release',
      ctaSecondary: 'Source on GitHub',
      deviceLabel: 'Watch size',
      reopen: 'Reopen',
      keyboardHint: 'Keyboard: focus the watch or a side button, then ↑ top, ↓ or Esc bottom, Enter for the focused button.',
      previewNote: 'Interactive preview – fonts and rendering are approximate, the real watch may differ slightly.',
      howTitle: 'How to operate it',
      howIntro: 'The touchscreen is off in the water – everything runs through the top and bottom buttons on the right side of the case.',
      howTopTitle: 'Top button',
      howTopText: 'Starts the swim, cycles setting values and returns to the start.',
      howBottomTitle: 'Bottom button',
      howBottomText: 'Opens settings, turns the page, exits the app and stops the swim.',
      screensTitle: 'Screens',
      screensIntro: 'Four views, jump straight to any of them. The watch follows along.',
      jumpStartTitle: 'Start',
      jumpStartDesc: 'Title, START and both button hints.',
      jumpSettingsTitle: 'Settings',
      jumpSettingsDesc: 'Seven pages, one setting per page.',
      jumpDoneTitle: 'Done',
      jumpDoneDesc: 'After page 7/7: go back or exit the app.',
      jumpSwimTitle: 'Swim',
      jumpSwimDesc: 'Lap, time, remaining target and pulse with simulated values.',
      detailsTitle: 'Design details',
      coloursTitle: 'Colours',
      swatchWhiteName: 'White',
      swatchWhiteRole: 'Title, lap number',
      swatchGrayName: 'Light grey',
      swatchGrayRole: 'Hints, LAP, PULSE',
      swatchYellowName: 'Yellow',
      swatchYellowRole: 'Time, setting value',
      swatchGreenName: 'Green',
      swatchGreenRole: 'START, DONE, remaining',
      swatchOrangeName: 'Orange',
      swatchOrangeRole: 'Pulse',
      coloursNote: 'Pure black saves power on AMOLED; every colour has one job.',
      typeTitle: 'Type',
      typeHintMeta: 'Hint · 4.6 % · 500',
      typeLabelMeta: 'Label · 5.5 % · 600',
      typeMediumMeta: 'Medium · 8 % · 600',
      typeLargeMeta: 'Large · 11.5 % · 700',
      typeLapMeta: 'Lap number · 26 % · 700',
      specimenHint: 'top: start',
      specimenLabel: 'Setting 1/7',
      specimenMedium: 'Swim App',
      specimenLarge: 'START',
      specimenLap: '999',
      typeNote: 'Fonts and rendering are approximate.',
      gridTitle: 'Grid',
      gridNote: 'All text is horizontally centred; its middle sits at the given percentage of display height.',
      gridStart: 'Start',
      gridSettings: 'Settings',
      gridDone: 'Done',
      gridSwim: 'Swim',
      devicesTitle: 'Devices',
      devicesNote: 'Same percentage grid on both; the preview scales the face 1 : 0.90.',
      featuresTitle: 'Features & limits',
      feat1t: 'Pre-wall vibration',
      feat1d: 'Buzzes shortly before the expected wall; lead time and pattern are adjustable.',
      feat2t: 'Pulse alarm with hysteresis',
      feat2d: 'Buzzes once above the threshold instead of continuously; hysteresis prevents flicker.',
      feat3t: 'Settings on the watch',
      feat3d: 'Seven values, changed right on the watch and stored locally.',
      feat4t: '20 unit tests',
      feat4d: '10 for the predictor, 10 for the pulse alarm.',
      feat5t: 'Water test pending',
      feat5d: 'Testing on the real Venu 4 in the water is still pending.',
      footerDisclaimer: 'Unofficial hobby/PoC project, not a Garmin product. Garmin, Venu and Connect IQ are trademarks of Garmin Ltd. or its subsidiaries.',
      footerPreview: 'Interactive design preview: fonts and rendering are approximate, the real watch may differ slightly.'
    }
  };

  const WATCH = {
    de: {
      hintTopStart: 'oben: Start',
      appName: 'Schwimm-App',
      start: 'START',
      hintBottomStart: 'unten: Einstellungen',
      hintTopSettings: 'oben: ändern',
      hintBottomSettings: 'unten: weiter',
      pageIndex: (i) => `Einstellung ${i}/7`,
      hintTopDone: 'oben: zurück',
      done: 'FERTIG',
      hintBottomDone: 'unten: beenden',
      lapLabel: 'BAHN',
      pulseLabel: 'PULS',
      closed: 'App beendet',
      hintReopen: 'oben: erneut öffnen',
      vibe: 'Vibration · Puls',
      off: 'aus',
      patterns: ['Kurz', 'Doppelt', 'Lang'],
      settingNames: ['Beckenlänge', 'Ziel-Strecke', 'Ziel-Zeit', 'Puls-Schwelle', 'Hysterese', 'Vorlauf', 'Vibrationsmuster'],
      titles: {
        start: 'Startseite',
        settings: (i, name) => `Einstellung ${i}/7 · ${name}`,
        done: 'Fertig',
        swim: 'Schwimmbildschirm (Demo)',
        exited: 'App beendet (simuliert)'
      },
      actions: {
        start: 'Obere Taste: Schwimmen starten · Untere Taste: Einstellungen öffnen',
        settings: 'Obere Taste: Wert ändern · Untere Taste: weiter',
        done: 'Obere Taste: zurück zum Start · Untere Taste: App beenden',
        swim: 'Obere Taste: ohne Funktion · Untere Taste: stoppen und speichern (simuliert)',
        exited: 'Obere Taste oder „Erneut öffnen“: zurück zum Start'
      },
      buttonLabels: {
        start: { top: 'Obere Taste: Schwimmen starten', bottom: 'Untere Taste: Einstellungen öffnen' },
        done: { top: 'Obere Taste: zurück zum Start', bottom: 'Untere Taste: App beenden' },
        swim: { top: 'Obere Taste: ohne Funktion', bottom: 'Untere Taste: stoppen und speichern (simuliert)' },
        exited: { top: 'Obere Taste: zurück zum Start', bottom: 'Untere Taste: ohne Funktion' }
      }
    },
    en: {
      hintTopStart: 'top: start',
      appName: 'Swim App',
      start: 'START',
      hintBottomStart: 'bottom: settings',
      hintTopSettings: 'top: change',
      hintBottomSettings: 'bottom: next',
      pageIndex: (i) => `Setting ${i}/7`,
      hintTopDone: 'top: back',
      done: 'DONE',
      hintBottomDone: 'bottom: exit',
      lapLabel: 'LAP',
      pulseLabel: 'PULSE',
      closed: 'App closed',
      hintReopen: 'top: reopen',
      vibe: 'Vibration · pulse',
      off: 'off',
      patterns: ['Short', 'Double', 'Long'],
      settingNames: ['Pool length', 'Target distance', 'Target time', 'HR threshold', 'HR hysteresis', 'Lead time', 'Vibration pattern'],
      titles: {
        start: 'Start screen',
        settings: (i, name) => `Setting ${i}/7 · ${name}`,
        done: 'Done',
        swim: 'Swim screen (demo)',
        exited: 'App closed (simulated)'
      },
      actions: {
        start: 'Top button: start swimming · Bottom button: open settings',
        settings: 'Top button: change value · Bottom button: next',
        done: 'Top button: back to start · Bottom button: exit app',
        swim: 'Top button: no action · Bottom button: stop and save (simulated)',
        exited: 'Top button or “Reopen”: back to start'
      },
      buttonLabels: {
        start: { top: 'Top button: start swimming', bottom: 'Bottom button: open settings' },
        done: { top: 'Top button: back to start', bottom: 'Bottom button: exit app' },
        swim: { top: 'Top button: no action', bottom: 'Bottom button: stop and save (simulated)' },
        exited: { top: 'Top button: back to start', bottom: 'Bottom button: no action' }
      }
    }
  };

  const SETTINGS = [
    { values: [25, 50], defaultIndex: 0, unit: 'm' },
    { values: [0, 250, 500, 750, 1000, 1500, 2000, 3000, 5000], defaultIndex: 0, unit: 'm', offZero: true },
    { values: [0, 5, 10, 15, 20, 30, 45, 60, 90], defaultIndex: 0, unit: 'min', offZero: true },
    { values: [100, 110, 120, 130, 140, 150, 160, 170, 180, 190, 200], defaultIndex: 5, unit: 'bpm' },
    { values: [0, 3, 5, 8, 10, 15], defaultIndex: 2, unit: 'bpm' },
    { values: [0, 2, 3, 4, 5, 6, 8, 10], defaultIndex: 3, unit: 's' },
    { values: [0, 1, 2], defaultIndex: 0, unit: 'pattern' }
  ];

  const state = {
    screen: 'start',
    page: 1,
    device: '45',
    lang: 'de',
    settings: SETTINGS.map((setting) => setting.defaultIndex),
    elapsed: 0,
    swim: null,
    timerId: null,
    vibeTimerId: null,
    vibeActive: false
  };

  const watch = document.querySelector('[data-testid="watch"]');
  const face = watch.querySelector('.watch__face');
  const vibeRow = watch.querySelector('.watch__vibe-row');
  const btnTop = document.querySelector('[data-testid="btn-top"]');
  const btnBottom = document.querySelector('[data-testid="btn-bottom"]');
  const reopen = document.querySelector('[data-testid="reopen"]');
  const settingsAnnounce = document.querySelector('[data-testid="settings-announce"]');
  const captionTitle = document.querySelector('.watch-caption__title');
  const captionActions = document.querySelector('.watch-caption__actions');
  const langDe = document.querySelector('[data-testid="lang-de"]');
  const langEn = document.querySelector('[data-testid="lang-en"]');
  const device45 = document.querySelector('[data-testid="device-45"]');
  const device41 = document.querySelector('[data-testid="device-41"]');

  let lastCaption = null;

  function settingValue(index) {
    return SETTINGS[index].values[state.settings[index]];
  }

  function settingName(index) {
    return WATCH[state.lang].settingNames[index];
  }

  function formatSettingValue(index) {
    const def = SETTINGS[index];
    const value = settingValue(index);
    const W = WATCH[state.lang];
    if (def.unit === 'pattern') {
      return W.patterns[value];
    }
    if (def.offZero && value === 0) {
      return W.off;
    }
    return `${value} ${def.unit}`;
  }

  function formatTime(totalSeconds) {
    let total = Math.max(0, Math.floor(totalSeconds));
    const hours = Math.floor(total / 3600);
    const minutes = Math.floor((total % 3600) / 60);
    const seconds = total % 60;
    if (hours > 0) {
      return `${hours}:${String(minutes).padStart(2, '0')}:${String(seconds).padStart(2, '0')}`;
    }
    return `${minutes}:${String(seconds).padStart(2, '0')}`;
  }

  function swimLap() {
    return Math.floor(state.elapsed / 15) + 1;
  }

  function hrAt(elapsed) {
    if (!state.swim || elapsed < 2) {
      return null;
    }
    const phase = Math.floor((elapsed - 2) / 10) % 2;
    return state.swim.hrThreshold + (phase === 0 ? 6 : -4);
  }

  function remainingText() {
    const snap = state.swim;
    if (!snap) {
      return '—';
    }
    const lap = swimLap();
    const completed = (lap - 1) * snap.poolLength;
    const distance = snap.targetDistance > 0
      ? Math.max(0, snap.targetDistance - completed)
      : null;
    const time = snap.targetTimeSeconds > 0
      ? Math.max(0, snap.targetTimeSeconds - state.elapsed)
      : null;
    if (distance === null && time === null) {
      return '—';
    }
    if (distance !== null && time === null) {
      return `${distance} m`;
    }
    if (distance === null) {
      return formatTime(time);
    }
    return `${distance} m  ${formatTime(time)}`;
  }

  function createFaceItem({ y, type, color, testid, text }) {
    const el = document.createElement('span');
    el.className = `face-item face-${type} c-${color}`;
    el.style.top = `${y}%`;
    if (testid) {
      el.dataset.testid = testid;
    }
    el.textContent = text;
    return el;
  }

  function buildFaceItems() {
    const W = WATCH[state.lang];
    const items = [];

    if (state.screen === 'start') {
      items.push(createFaceItem({ y: 8, type: 'hint', color: 'gray', testid: 'w-hint-top', text: W.hintTopStart }));
      items.push(createFaceItem({ y: 28, type: 'medium', color: 'white', testid: 'w-app-name', text: W.appName }));
      items.push(createFaceItem({ y: 54, type: 'large', color: 'green', testid: 'w-start', text: W.start }));
      items.push(createFaceItem({ y: 92, type: 'hint', color: 'gray', testid: 'w-hint-bottom', text: W.hintBottomStart }));
    } else if (state.screen === 'settings') {
      const index = state.page - 1;
      items.push(createFaceItem({ y: 8, type: 'hint', color: 'gray', testid: 'w-hint-top', text: W.hintTopSettings }));
      items.push(createFaceItem({ y: 22, type: 'label', color: 'gray', testid: 'w-page-index', text: W.pageIndex(state.page) }));
      items.push(createFaceItem({ y: 38, type: 'medium', color: 'white', testid: 'w-setting-name', text: settingName(index) }));
      items.push(createFaceItem({ y: 58, type: 'large', color: 'yellow', testid: 'w-setting-value', text: formatSettingValue(index) }));
      items.push(createFaceItem({ y: 92, type: 'hint', color: 'gray', testid: 'w-hint-bottom', text: W.hintBottomSettings }));
    } else if (state.screen === 'done') {
      items.push(createFaceItem({ y: 8, type: 'hint', color: 'gray', testid: 'w-hint-top', text: W.hintTopDone }));
      items.push(createFaceItem({ y: 50, type: 'large', color: 'green', text: W.done }));
      items.push(createFaceItem({ y: 92, type: 'hint', color: 'gray', testid: 'w-hint-bottom', text: W.hintBottomDone }));
    } else if (state.screen === 'swim') {
      const hr = hrAt(state.elapsed);
      items.push(createFaceItem({ y: 6, type: 'label', color: 'gray', text: W.lapLabel }));
      items.push(createFaceItem({ y: 22, type: 'lap', color: 'white', testid: 'w-lap', text: String(swimLap()) }));
      items.push(createFaceItem({ y: 46, type: 'large', color: 'yellow', testid: 'w-time', text: formatTime(state.elapsed) }));
      items.push(createFaceItem({ y: 63, type: 'medium', color: 'green', testid: 'w-remaining', text: remainingText() }));
      items.push(createFaceItem({ y: 80, type: 'large', color: 'orange', testid: 'w-hr', text: hr === null ? '—' : String(hr) }));
      items.push(createFaceItem({ y: 94, type: 'label', color: 'gray', text: W.pulseLabel }));
    } else if (state.screen === 'exited') {
      items.push(createFaceItem({ y: 50, type: 'medium', color: 'gray', text: W.closed }));
      items.push(createFaceItem({ y: 92, type: 'hint', color: 'gray', testid: 'w-hint-bottom', text: W.hintReopen }));
    }

    return items;
  }

  function updateButtonLabels() {
    const W = WATCH[state.lang];
    let topLabel;
    let bottomLabel;
    if (state.screen === 'settings') {
      topLabel = state.lang === 'de' ? 'Obere Taste: Wert ändern' : 'Top button: change value';
      bottomLabel = state.page < 7
        ? (state.lang === 'de' ? 'Untere Taste: weiter' : 'Bottom button: next')
        : (state.lang === 'de' ? 'Untere Taste: Fertig' : 'Bottom button: done');
    } else {
      const labels = W.buttonLabels[state.screen];
      topLabel = labels.top;
      bottomLabel = labels.bottom;
    }
    btnTop.setAttribute('aria-label', topLabel);
    btnTop.title = topLabel;
    btnBottom.setAttribute('aria-label', bottomLabel);
    btnBottom.title = bottomLabel;
  }

  function renderWatch() {
    watch.dataset.screen = state.screen;
    watch.dataset.device = state.device;
    if (state.screen === 'settings') {
      watch.dataset.page = String(state.page);
    } else {
      watch.removeAttribute('data-page');
    }
    face.replaceChildren(...buildFaceItems());
    reopen.hidden = state.screen !== 'exited';
    updateButtonLabels();
  }

  function renderCaption() {
    const W = WATCH[state.lang];
    let title;
    if (state.screen === 'settings') {
      title = W.titles.settings(state.page, settingName(state.page - 1));
    } else {
      title = W.titles[state.screen];
    }
    const actions = W.actions[state.screen];
    const key = `${title}\u0000${actions}`;
    if (key === lastCaption) {
      return;
    }
    lastCaption = key;
    captionTitle.textContent = title;
    captionActions.textContent = actions;
  }

  function renderVibe() {
    if (state.vibeActive && state.screen === 'swim') {
      let el = vibeRow.querySelector('[data-testid="vibe-indicator"]');
      if (!el) {
        el = document.createElement('span');
        el.className = 'vibe-indicator';
        el.dataset.testid = 'vibe-indicator';
        el.setAttribute('aria-hidden', 'true');
        vibeRow.replaceChildren(el);
      }
      el.textContent = WATCH[state.lang].vibe;
    } else {
      vibeRow.replaceChildren();
    }
  }

  function updateToggles() {
    langDe.setAttribute('aria-pressed', String(state.lang === 'de'));
    langEn.setAttribute('aria-pressed', String(state.lang === 'en'));
    device45.setAttribute('aria-pressed', String(state.device === '45'));
    device41.setAttribute('aria-pressed', String(state.device === '41'));
  }

  function applyLanguage() {
    const copy = I18N[state.lang];
    document.documentElement.lang = state.lang;
    document.title = copy.docTitle;
    document.querySelectorAll('[data-i18n]').forEach((el) => {
      const value = copy[el.dataset.i18n];
      if (typeof value === 'string' && el.textContent !== value) {
        el.textContent = value;
      }
    });
    document.querySelectorAll('[data-i18n-aria]').forEach((el) => {
      const value = copy[el.dataset.i18nAria];
      if (typeof value === 'string' && el.getAttribute('aria-label') !== value) {
        el.setAttribute('aria-label', value);
      }
    });
  }

  function clearSwimTimers() {
    if (state.timerId !== null) {
      clearInterval(state.timerId);
      state.timerId = null;
    }
    if (state.vibeTimerId !== null) {
      clearTimeout(state.vibeTimerId);
      state.vibeTimerId = null;
    }
    state.vibeActive = false;
  }

  function renderAll() {
    renderWatch();
    renderCaption();
    renderVibe();
    updateToggles();
  }

  function goStart() {
    clearSwimTimers();
    state.screen = 'start';
    renderAll();
  }

  function goSettings(page) {
    clearSwimTimers();
    state.screen = 'settings';
    state.page = page;
    renderAll();
  }

  function goDone() {
    clearSwimTimers();
    state.screen = 'done';
    renderAll();
  }

  function goExited() {
    clearSwimTimers();
    state.screen = 'exited';
    renderAll();
  }

  function startSwimDemo() {
    clearSwimTimers();
    state.screen = 'swim';
    state.elapsed = 0;
    state.swim = {
      poolLength: settingValue(0),
      targetDistance: settingValue(1),
      targetTimeSeconds: settingValue(2) * 60,
      hrThreshold: settingValue(3)
    };
    renderAll();
    state.timerId = setInterval(tick, 1000);
  }

  function updateSwimFace() {
    const set = (testid, text) => {
      const el = face.querySelector(`[data-testid="${testid}"]`);
      if (el) {
        el.textContent = text;
      }
    };
    set('w-lap', String(swimLap()));
    set('w-time', formatTime(state.elapsed));
    set('w-remaining', remainingText());
    const hr = hrAt(state.elapsed);
    set('w-hr', hr === null ? '—' : String(hr));
  }

  function showVibe() {
    if (state.vibeTimerId !== null) {
      clearTimeout(state.vibeTimerId);
    }
    state.vibeActive = true;
    renderVibe();
    state.vibeTimerId = setTimeout(() => {
      state.vibeActive = false;
      state.vibeTimerId = null;
      renderVibe();
    }, 700);
  }

  function tick() {
    if (state.screen !== 'swim') {
      return;
    }
    const previousHr = hrAt(state.elapsed);
    state.elapsed += 1;
    const hr = hrAt(state.elapsed);
    updateSwimFace();
    if (hr !== null && hr > state.swim.hrThreshold &&
        (previousHr === null || previousHr <= state.swim.hrThreshold)) {
      showVibe();
    }
  }

  function cycleSetting() {
    const index = state.page - 1;
    const length = SETTINGS[index].values.length;
    state.settings[index] = (state.settings[index] + 1) % length;
    renderWatch();
    renderCaption();
    settingsAnnounce.textContent = `${settingName(index)}: ${formatSettingValue(index)}`;
  }

  function pressTop() {
    switch (state.screen) {
      case 'start':
        startSwimDemo();
        break;
      case 'settings':
        cycleSetting();
        break;
      case 'done':
        goStart();
        break;
      case 'swim':
        break;
      case 'exited':
        goStart();
        break;
    }
  }

  function pressBottom() {
    switch (state.screen) {
      case 'start':
        goSettings(1);
        break;
      case 'settings':
        if (state.page < 7) {
          goSettings(state.page + 1);
        } else {
          goDone();
        }
        break;
      case 'done':
        goExited();
        break;
      case 'swim':
        goStart();
        break;
      case 'exited':
        break;
    }
  }

  function showPressed(button) {
    if (button._pressTimer) {
      clearTimeout(button._pressTimer);
    }
    button.classList.add('is-pressed');
    button._pressTimer = setTimeout(() => {
      button.classList.remove('is-pressed');
      button._pressTimer = null;
    }, 160);
  }

  function setLanguage(lang) {
    if (state.lang === lang) {
      updateToggles();
      return;
    }
    state.lang = lang;
    applyLanguage();
    updateToggles();
    renderWatch();
    renderCaption();
    renderVibe();
  }

  function setDevice(device) {
    state.device = device;
    watch.dataset.device = device;
    updateToggles();
  }

  function jumpTo(screen) {
    if (screen === 'start') {
      goStart();
    } else if (screen === 'settings') {
      goSettings(1);
    } else if (screen === 'done') {
      goDone();
    } else if (screen === 'swim') {
      startSwimDemo();
    }
    const reduceMotion = window.matchMedia('(prefers-reduced-motion: reduce)').matches;
    const stage = document.querySelector('[data-testid="watch-stage"]');
    stage.scrollIntoView({ behavior: reduceMotion ? 'auto' : 'smooth', block: 'center' });
    watch.focus({ preventScroll: true });
  }

  btnTop.addEventListener('click', () => {
    showPressed(btnTop);
    pressTop();
  });

  btnBottom.addEventListener('click', () => {
    showPressed(btnBottom);
    pressBottom();
  });

  reopen.addEventListener('click', () => {
    pressTop();
    watch.focus();
  });

  langDe.addEventListener('click', () => setLanguage('de'));
  langEn.addEventListener('click', () => setLanguage('en'));
  device45.addEventListener('click', () => setDevice('45'));
  device41.addEventListener('click', () => setDevice('41'));

  document.querySelectorAll('[data-jump]').forEach((button) => {
    button.addEventListener('click', () => jumpTo(button.dataset.jump));
  });

  watch.addEventListener('keydown', (event) => {
    if (event.ctrlKey || event.metaKey || event.altKey) {
      return;
    }
    if (event.key === 'ArrowUp') {
      event.preventDefault();
      pressTop();
    } else if (event.key === 'ArrowDown' || event.key === 'Escape') {
      event.preventDefault();
      pressBottom();
    } else if (event.key === 'Enter' && event.target === watch) {
      event.preventDefault();
      pressTop();
    }
  });

  applyLanguage();
  renderAll();
})();
