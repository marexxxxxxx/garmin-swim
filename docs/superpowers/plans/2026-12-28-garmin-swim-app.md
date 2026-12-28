# Garmin Schwimm-App (PoC) Implementation Plan

> **For agentic workers:** REQUIRED SUB-SKILL: Use superpowers:subagent-driven-development or superpowers:executing-plans to implement this plan task-by-task. Steps use checkbox (`- [ ]`) syntax for tracking.

**Goal:** Eine eigenständige Connect-IQ-Schwimm-Aktivitäts-App für die Garmin Venu 4, die während des Pool-Schwimmens Bahn-Nummer, Zeit, verbleibende Strecke/Zeit und Puls anzeigt und kurz vor dem Anschlag sowie bei zu hohem Puls vibriert.

**Architecture:** Eine Watch-App als Aktivität (Pool-Schwimmen) zeichnet die Aktivität über `ActivityRecording.createSession` auf und nutzt die native Wenden-Erkennung der Uhr. Eine `WatchUi.View` liest in `onUpdate` die Schwimm-/Puls-Metriken aus `Activity.Info` und rendert sie. Zwei pure Logik-Module (`Predictor`, `HrAlerter`) entscheiden die Vibrationen und sind isoliert testbar.

**Tech Stack:** Monkey C, Connect IQ SDK (Build-Host: Java 21 vorhanden, SDK noch zu installieren).

**Spec:** `docs/superpowers/specs/2026-12-28-garmin-swim-app-design.md`

## Global Constraints

- Zielgerät: Garmin **Venu 4** (45 mm, 454×454 px) **und** Venu 4S (41 mm, 390×390 px). Produkt-IDs (`venu4`/`venu4s`) und CIQ-Min-Version beim Scaffold aus der SDK-Geräteliste verifizieren.
- Sprache **Monkey C**; Build nur headless via `monkeyc` (grafischer Simulator hier nicht verfügbar).
- Im Wasser ist Touch deaktiviert → Bedienung nur über die 2 Tasten; Einstellungen werden **vor** dem Schwimmen gesetzt.
- Vibration ausschließlich über `Attention.vibrate([...])`.
- Gepinnte Defaults (alle konfigurierbar): Vorlauf `4 s`, Puls-Schwelle `150 bpm`, Hysterese `5 bpm`, Beckenlänge `25 m`, Ziel optional.
- **Kein Web, kein `frontend_planerorg`** — nur die Uhr.

## Testing-Adaptation (wichtig für planerorg)

Monkey C hat **kein Standard-Unit-Test-Framework**. Automatisierte Prüfung ist der **`monkeyc`-Build** (headless, liefert Exit-Code). Die beiden puren Logik-Module (Predictor, HrAlerter) werden als reine Funktionen mit klaren Signaturen gebaut und bekommen kleine **Selbsttest-Asserts** (`Debug.print` + Fehler bei Verletzung), die im Simulator laufen, sobald ein Display verfügbar ist. Der **echte Beweis im Wasser** läuft über den Nutzer auf der Venu 4 (hier nicht möglich). `test-agent` daher nur für die puren Logik-Module einsetzen; UI-/App-Glue wird mit `implementer` + `reviewer` (Build + Review gegen Akzeptanzkriterien) verifiziert.

## Review Focus

1. **Erste Bahn ohne Historie** — kein gleitender Mittelwert vorhanden → keine Vorhersage-Vibration, keine Division durch Null, keine negative Restzeit. → Task 3.
2. **Gleitet der Mittelwert korrekt** über mehrere Bahnen, auch bei einem stark abweichenden Ausreißer (Tempo-Einbruch). → Task 3.
3. **HR-Sensordaten fehlen** (optischer Sensor liefert im Wasser zeitweise nichts / `currentHeartRate == null`) → kein Crash, kein Dauer-Vibrieren. → Task 4.
4. **Hysterese** verhindert Dauer-Vibrieren an der Schwelle (ein Vibrieren pro Überquerung, erst nach Abfall unter `Schwelle − Hysterese` wieder scharf). → Task 4.
5. **Ziel fehlt/nicht gesetzt** → Anzeige zeigt nur „—" für verbleibend statt Absturz. → Task 2.

---

### Task 1: SDK-Installation & Projektgerüst (baut leer)

**Files:**
- Create: `manifest.xml`, `monkey.jungle`, `resources/strings/strings.xml`, `source/SwimApp.mc`, `source/SwimView.mc`, `source/SwimDelegate.mc`

**Interfaces:**
- Produces: ein mit `monkeyc` baubares Minimalprojekt (App-Name aus `strings.xml`), auf dem alle weiteren Tasks aufbauen.

- [ ] **Step 1: Connect-IQ-SDK installieren**
  SDK von Garmin herunterladen (aktuelles Release), nach `~/connectiq` entpacken, `bin/monkeyc` und `bin/connectiq` in PATH aufnehmen. `monkeyc --version` muss eine Versionsnummer ausgeben.

- [ ] **Step 2: Projektgerüst anlegen**
  `manifest.xml` (Typ `watch-app`, Produkte `venu4` + `venu4s`, Permissions `ActivityRecording` + `SensorHistory`), `monkey.jungle` (Projektname, Min-SDK-Version der Venu 4), `strings.xml` (App-Name). Minimale `SwimApp.mc` (AppBase), leere `SwimView.mc` (View mit statischem Text), leere `SwimDelegate.mc` (BehaviorDelegate).

- [ ] **Step 3: Build verifizieren**
  Run: `monkeyc -f monkey.jungle -y developer_key -o bin/out.prg -d venu4`
  Expected: Exit-Code 0, `bin/out.prg` existiert. (Developer-Key bei Bedarf mit `connectiq` erzeugen.)

- [ ] **Step 4: Commit**

```bash
git init && git add manifest.xml monkey.jungle resources source && git commit -m "scaffold swim app (builds)"
```

---

### Task 2: Schwimm-Aktivität + Anzeige

**Files:**
- Modify: `source/SwimApp.mc`, `source/SwimView.mc`, `source/SwimDelegate.mc`
- Create: `source/SwimMetrics.mc`

**Interfaces:**
- Produces: `SwimApp` als `WATCH_APP_TYPE_ACTIVITY` mit Aufzeichnung (`ActivityRecording.createSession`, Sport Schwimmen, `:poolLength`); `SwimView.onUpdate` rendert vier Werte; `SwimMetrics` kapselt den Zugriff auf `Activity.Info` (Längen-Zähler, `elapsedTime`, `currentHeartRate`, Reststrecke/-zeit).

- [ ] **Step 1: `SwimMetrics` schreiben**
  Eine Klasse, die aus `Activity.Info` die Anzeige-Werte liefert: `currentLength as Number`, `elapsedSeconds as Float`, `heartRate as Number or null`, `remainingDistance as Number or null`, `remainingSeconds as Float or null` (beide `null` wenn kein Ziel gesetzt — deckt Review Focus 5 ab).

- [ ] **Step 2: `SwimApp` als Aktivität konfigurieren**
  Watch-App-Typ auf Aktivität setzen; beim Start eine Schwimm-Session mit `:poolLength` aus den Einstellungen aufzeichnen.

- [ ] **Step 3: `SwimView` rendert die vier Werte**
  Layout: große Bahn-Nummer oben, darunter verstrichene Zeit, darunter verbleibende Strecke/Zeit (`—` wenn `null`), unten Puls (`—` wenn `null`). `onUpdate` ruft `SwimMetrics` auf. Kontrastreich (AMOLED), lesbar ohne Touch.

- [ ] **Step 4: Build verifizieren**
  Run: `monkeyc -f monkey.jungle -y developer_key -o bin/out.prg -d venu4`
  Expected: Exit-Code 0.

- [ ] **Step 5: Commit**

```bash
git add source && git commit -m "swim activity + live display"
```

---

### Task 3: Vorhersage-Vibration vor dem Anschlag (Predictor)

**Files:**
- Create: `source/Predictor.mc`, `source/SelfTest.mc`
- Modify: `source/SwimView.mc`

**Interfaces:**
- Consumes: Längen-Erkennung (Wende) aus Task 2 (Längen-Zähler wechselt).
- Produces:
  - `function Predictor.recordLength(seconds as Float) as Void` — speichert eine abgeschlossene Bahn, aktualisiert gleitenden Mittelwert `avgLengthSeconds`.
  - `function Predictor.buzzElapsedSeconds() as Float` — Zeitpunkt innerhalb der Bahn, ab dem vibriert wird (`avgLengthSeconds - leadSeconds`); `-1.0` wenn noch keine Historie (Review Focus 1).
  - `function shouldBuzz(elapsed as Float) as Boolean` — `true`, wenn `elapsed >= buzzElapsedSeconds()`, aber nur einmal pro Bahn (Flag).
  - `function Predictor.configure(leadSeconds as Float) as Void`.

- [ ] **Step 1: Failing self-test schreiben** (in `SelfTest.mc`, reine Funktionen)

```monkeyc
// assert: ohne Historie liefert buzzElapsedSeconds() -1.0 und shouldBuzz() false
// assert: nach recordLength(30.0) x2 => avg 30; buzzElapsedSeconds() == 30 - lead(4) == 26.0
// assert: shouldBuzz(25.9) == false, shouldBuzz(26.0) == true, zweiter Aufruf same-length false (Flag)
// assert: Ausreißer recordLength(60.0) dämpft avg (kein Sprung auf 60)
```

- [ ] **Step 2: Self-test ausführen und Fehlschlag bestätigen**
  Expected: Asserts schlagen fehl (Predictor noch nicht implementiert). (Läuft im Simulator; headless per Code-Review bestätigen.)

- [ ] **Step 3: `Predictor` implementieren**
  Gleitender Mittelwert (z. B. einfacher arithmetischer Mittelwert der letzten N=5 Bahnen), `leadSeconds` konfigurierbar, Einmal-pro-Bahn-Flag, `-1.0` ohne Historie.

- [ ] **Step 4: Self-test grün + Build**
  Run: `monkeyc -f monkey.jungle -y developer_key -o bin/out.prg -d venu4`
  Expected: Self-test-Asserts bestehen, Exit-Code 0.

- [ ] **Step 5: In `SwimView` verdrahten**
  Bei Wende (`recordLength` mit Bahn-Dauer) aufrufen, Timer pro Bahn zurücksetzen; in `onUpdate` `shouldBuzz(elapsed)` prüfen und bei `true` einmalig `Attention.vibrate([...])`.

- [ ] **Step 6: Commit**

```bash
git add source && git commit -m "predictive pre-wall vibration"
```

---

### Task 4: Puls-Vibration (HrAlerter)

**Files:**
- Create: `source/HrAlerter.mc`
- Modify: `source/SwimView.mc`, `source/SelfTest.mc`

**Interfaces:**
- Produces:
  - `function HrAlerter.configure(threshold as Number, hysteresis as Number) as Void`
  - `function HrAlerter.update(hr as Number or null) as Boolean` — `true` nur beim Aufwärts-Überqueren der Schwelle; danach erst wieder scharf, wenn `hr < threshold - hysteresis` (Review Focus 3+4). `null` → `false`, kein Crash.

- [ ] **Step 1: Failing self-test schreiben**

```monkeyc
// assert: update(null) == false
// assert: 140 -> 151 (threshold 150) => true einmal; weiter 160 => false (kein Dauer-Buzz)
// assert: erst nach < 145 (150-5 Hysterese) wieder scharf, dann 151 => true erneut
```

- [ ] **Step 2: Self-test ausführen und Fehlschlag bestätigen**
  Expected: Asserts schlagen fehl.

- [ ] **Step 3: `HrAlerter` implementieren**
  Zustand `above`/`armed`; Aufwärts-Flanke mit Hysterese-Re-Armierung; `null`-safe.

- [ ] **Step 4: Self-test grün + Build**
  Run: `monkeyc -f monkey.jungle -y developer_key -o bin/out.prg -d venu4`
  Expected: Asserts bestehen, Exit-Code 0.

- [ ] **Step 5: In `SwimView` verdrahten**
  In `onUpdate` `hrAlerter.update(heartRate)` aufrufen; bei `true` vibrieren.

- [ ] **Step 6: Commit**

```bash
git add source && git commit -m "hr threshold vibration with hysteresis"
```

---

### Task 5: Einstellungen, Sideload-Paket & Abschluss-Review

**Files:**
- Create: `resources/settings/settings.xml` (Garmin-Connect-Eigenschaften) und Vor-Schwimmen-Menü in `source/SwimDelegate.mc`
- Modify: `source/SwimApp.mc`, `monkey.jungle` (Release-Build)

**Interfaces:**
- Consumes: `Predictor.configure`, `HrAlerter.configure`, Pool-Länge/Ziel aus Task 2.

- [ ] **Step 1: Einstellungen ergänzen**
  Konfigurierbar: Beckenlänge, Ziel (Strecke/Zeit, optional), Puls-Schwelle, Vorlauf, Vibrationsmuster. Als Garmin-Connect-Eigenschaften **und** als Tasten-Menü vor dem Start.

- [ ] **Step 2: Einstellungen an App-Boot anwenden**
  Beim Start Werte lesen und in `Predictor`/`HrAlerter`/Session (`:poolLength`, Ziel) übernehmen.

- [ ] **Step 3: Release-Build + Paket erzeugen**
  Run: Release-Build für `venu4` **und** `venu4s`; `.iq`/`.prg` erzeugen.
  Expected: Exit-Code 0, Pakete liegen in `bin/`.

- [ ] **Step 4: Abschluss-Review gegen Akzeptanzkriterien**
  Reviewer prüft die 3 Akzeptanzkriterien aus der Spec gegen den Code (Build + Read), benennt Lücken offen.

- [ ] **Step 5: Installationsanleitung + Commit**

```bash
git add -A && git commit -m "settings + sideload package"
```

Anleitung (für den Nutzer): Paket auf die Venu 4 via Garmin Express / Connect Mobile (sideload) bzw. Connect-IQ-Store-Dev-Modus bringen; Beckenlänge, Ziel, Puls-Schwelle und Vorlauf vor dem Schwimmen setzen; echten Wasser-Test dokumentieren (Bahnen erkannt? Vibration vor dem Anschlag? Puls-Alarm?).
