# Garmin Schwimm-App (Connect IQ)

Eigenständige Garmin-Watch-App (Aktivitäts-App) für das Pool-Schwimmen auf der **Venu 4**.
Während des Trainings zeigt sie die aktuelle **Bahn**, die **verstrichene Zeit**, die
**Reststrecke/Restzeit** gegen ein optionales Ziel und den **Puls**. Zusätzlich vibriert sie
**kurz vor dem Anschlag** (Vorhersage aus den bisherigen Bahnen) und **bei Puls über Schwelle**.

> **Hinweis:** Inoffizielles Hobby-/PoC-Projekt, kein Produkt von Garmin. Nutzung auf eigene
> Verantwortung. Garmin, Venu und Connect IQ sind Marken von Garmin Ltd. bzw. seinen
> Tochtergesellschaften.

## Website: Uhrendesign online ansehen

**Live-Vorschau:** https://marexxxxxxx.github.io/garmin-swim/

Die interaktive Website zeigt das Uhrendesign in beiden Venu-4-Größen (45 mm und 41 mm/4S),
auf Deutsch und Englisch, mit funktionierender 2-Tasten-Bedienung zum Durchklicken aller
Bildschirme (Start, Einstellungen, Fertig, Schwimmen). Der Quellcode der Seite liegt in
`docs/` (`index.html`, `styles.css`, `app.js`); lokal starten mit:

```bash
python3 -m http.server 8000 --directory docs
# dann http://localhost:8000/ öffnen
```

## Features

- Bahn-Nummer, verstrichene Zeit, verbleibende Strecke/Zeit und Puls auf einen Blick
- Vorhersage-Vibration kurz vor dem Anschlag (lernende Bahnzeit, konfigurierbarer Vorlauf)
- Puls-Alarm mit Hysterese gegen Dauer-Vibrieren
- Verschiedene Vibrationsmuster für die Vorhersage (kurz, doppelt, lang); Puls-Alarm mit
  eigenem Mehrfach-Muster
- Einstellungen vor dem Schwimmen direkt über die 2 Tasten; zusätzlich App-Einstellungen
  für Garmin Connect/Garmin Express hinterlegt
- Native Schwimm-Aufzeichnung über `ActivityRecording` (Sport Schwimmen, Bahnschwimmen)
- Bedienung ohne Touch (im Wasser ist der Touchscreen deaktiviert)

## Kompatible Uhren

| Datei | Gerät | Display |
| --- | --- | --- |
| `SwimApp-venu445mm.prg` | **Venu 4 45 mm** (`venu445mm`) | 454 × 454 px, AMOLED |
| `SwimApp-venu441mm.prg` | **Venu 4 41 mm / Venu 4S** (`venu441mm`) | 390 × 390 px, AMOLED |

Andere Garmin-Modelle werden nicht unterstützt (nicht getestet).

## Installation

Es gibt zwei Wege: die fertige App aus den GitHub-Releases auf die Uhr kopieren
(**empfohlen**) oder selbst aus dem Quellcode bauen.

### Variante A: Fertige App von GitHub Releases installieren (empfohlen)

1. Öffne die [GitHub-Releases](https://github.com/marexxxxxxx/garmin-swim/releases/latest)
   und lade die passende Datei für deine Uhr herunter:
   - **Venu 4 45 mm:** `SwimApp-venu445mm.prg`
   - **Venu 4 41 mm / 4S:** `SwimApp-venu441mm.prg`
2. Verbinde die Uhr mit einem **USB-Datenkabel** mit dem Computer und entsperre sie.
   Bestätige auf der Uhr ggf. den Dateiübertragungs-/MTP-Hinweis.
3. Kopiere die `.prg`-Datei in den Ordner **`GARMIN/APPS/`** auf der Uhr:
   - **Windows:** Uhr erscheint im Explorer als Gerät, z. B. „Venu 4“ →
     *Interner Speicher* → `GARMIN` → `APPS` → Datei hineinkopieren.
   - **macOS:** Der Finder unterstützt MTP nicht. Nutze z. B. **OpenMTP** oder
     **Android File Transfer**, öffne dort `Interner Speicher` → `GARMIN` → `APPS` und
     kopiere die Datei hinein.
   - **Linux:** MTP über GVfs (z. B. Dateimanager oder
     `/run/user/<UID>/gvfs/mtp:host=.../Interner Speicher/GARMIN/APPS`) oder ein
     MTP-Werkzeug wie `android-file-transfer`.
4. Trenne die Uhr sicher („Hardware sicher entfernen“ bzw. Uhr auswerfen) und ziehe das
   Kabel ab.
5. Starte auf der Uhr die App **Schwimm-App** (bzw. *Swim App*) aus der App-Liste.
   Erscheint sie nicht sofort, starte die Uhr einmal neu.

**Aktualisieren:** Alte `.prg`-Datei in `GARMIN/APPS/` durch die neue ersetzen (bzw.
löschen und neu kopieren) und die Uhr ggf. neu starten.

**Hinweis zur `.iq`-Datei:** `SwimApp.iq` ist ein Store-/Upload-Paket (mit einem lokalen
Entwickler-Key signiert) und nicht für die USB-Installation gedacht. Für die Uhr reicht
immer die passende `.prg`-Datei.

#### Wenn etwas nicht klappt

- **App erscheint nicht auf der Uhr:** Pfad muss exakt `GARMIN/APPS/` sein (nicht in
  einem Unterordner), richtige Datei für das Modell gewählt, Uhr neu gestartet.
- **Kopieren schlägt fehl:** USB-Datenkabel statt reinem Ladekabel verwenden, Uhr
  entsperren, auf macOS MTP-Tool nutzen, ggf. anderen USB-Port probieren.
- **Keine Einstellungen in Garmin Connect sichtbar:** Bei per USB sideloaded `.prg` kann
  Garmin Connect/Express die App-Einstellungen nicht anzeigen. Stelle die Werte dann vor
  dem Schwimmen direkt über das 2-Tasten-Menü auf der Uhr ein.
- **App stürzt ab / verhält sich unerwartet:** Uhr-Modell, Firmware-Version und
  Reproduktionsschritte notieren und als GitHub-Issue melden.

### Variante B: Selbst bauen

Voraussetzungen:

- **Java 21**
- **Connect IQ SDK** (getestet mit **9.3.1**) inkl. Geräteprofile `venu445mm` und
  `venu441mm` (über den Connect-IQ-SDK-Manager installieren, siehe
  [Garmin Developer – Get the SDK](https://developer.garmin.com/connect-iq/sdk/))
- `monkeyc` im `PATH` (liegt im SDK unter `bin/`)

Developer-Key erzeugen (falls nicht vorhanden):

```bash
openssl genrsa -out developer_key.pem 4096
openssl pkcs8 -topk8 -inform PEM -outform DER -in developer_key.pem -out developer_key.der -nocrypt
```

Release-Builds erzeugen:

```bash
KEY="$HOME/developer_key.der"
mkdir -p bin

# Venu 4 45 mm
monkeyc -r -f monkey.jungle -y "$KEY" -o bin/SwimApp-venu445mm.prg -d venu445mm

# Venu 4 41 mm / 4S
monkeyc -r -f monkey.jungle -y "$KEY" -o bin/SwimApp-venu441mm.prg -d venu441mm

# Optional: Store-/Upload-Paket für Connect IQ
monkeyc -e -f monkey.jungle -y "$KEY" -o bin/SwimApp.iq
```

Die erzeugten `.prg`-Dateien wie unter
[Variante A](#variante-a-fertige-app-von-github-releases-installieren-empfohlen) auf die
Uhr kopieren.

## Bedienung

Im Wasser ist der Touchscreen deaktiviert – die Bedienung erfolgt ausschließlich über die
**2 Tasten** (oben = `enter`/Start, unten = `esc`/Zurück).

- **Startbildschirm:** zeigt Titel und `START`.
  - **Obere Taste:** Schwimmen starten (Aufzeichnung startet automatisch).
  - **Untere Taste:** Einstellungsseiten öffnen (Seite 1/7).
- **Einstellungsseiten (1/7 bis 7/7):** eine Einstellung pro Seite.
  - **Obere Taste:** Wert ändern (durch die erlaubten Werte durchschalten; wird sofort
    lokal auf der Uhr gespeichert).
  - **Untere Taste:** nächste Einstellungsseite (nach Seite 7/7 folgt die Seite „Fertig“).
- **Seite „Fertig“:**
  - **Obere Taste:** zurück zum Startbildschirm.
  - **Untere Taste:** App beenden.
- **Schwimmbildschirm:** zeigt Bahn, verstrichene Zeit, Reststrecke/-zeit und Puls.
  - **Untere Taste:** Aufzeichnung stoppen & speichern, zurück zum Startbildschirm.

## Einstellungen

Die Werte lassen sich vor dem Schwimmen direkt auf der Uhr über das 2-Tasten-Menü setzen.
Zusätzlich sind App-Einstellungen (Properties + Settings) für **Garmin Connect / Garmin
Express** hinterlegt; ob diese bei einer per USB sideloaded `.prg` dort angezeigt werden,
sollte auf der echten Uhr geprüft werden (kann von der Installationsart abhängen).

Änderungen im Uhrmenü werden **lokal auf der Uhr** in den App-Properties gespeichert.
In Garmin Connect/Garmin Express geänderte Einstellungen werden beim nächsten Start der
App bzw. des Schwimmens übernommen und können lokale Werte beim nächsten Abgleich
überschreiben.

| Einstellung | Schlüssel | Standard | Erlaubte Werte (Uhr-Menü) |
| --- | --- | --- | --- |
| Beckenlänge | `poolLength` | 25 m | 25, 50 m |
| Ziel-Strecke | `targetDistance` | aus (0 m) | aus, 250, 500, 750, 1000, 1500, 2000, 3000, 5000 m |
| Ziel-Zeit | `targetTimeMinutes` | aus (0 min) | aus, 5, 10, 15, 20, 30, 45, 60, 90 min |
| Puls-Schwelle | `hrThreshold` | 150 bpm | 100–200 bpm (in 10er-Schritten) |
| Hysterese | `hrHysteresis` | 5 bpm | 0, 3, 5, 8, 10, 15 bpm |
| Vorlauf | `leadSeconds` | 4 s | 0, 2, 3, 4, 5, 6, 8, 10 s |
| Vibrationsmuster | `vibrationPattern` | 0 = kurz | 0 = kurz, 1 = doppelt, 2 = lang |

Eigene Werte aus Garmin Connect, die nicht in der Uhr-Liste vorkommen, werden beim
Weiterschalten auf den nächsten größeren erlaubten Wert gesetzt (bzw. auf den ersten).

## Tests & Entwicklung

### Projektstruktur

| Pfad | Inhalt |
| --- | --- |
| `source/SwimApp.mc` | App-Einstieg (`AppBase`), initialer View + Settings-Callback |
| `source/SwimSetupView.mc` | Start- und Einstellungsseiten (2-Tasten-Menü) |
| `source/SwimDelegate.mc` | `SwimSetupDelegate` (Seitennavigation) und `SwimDelegate` |
| `source/SwimView.mc` | Schwimmbildschirm, Session-Lebenszyklus, Vibration |
| `source/SwimMetrics.mc` | Anzeige-Werte aus `Activity.Info` (Bahn, Zeit, Rest, Puls) |
| `source/Predictor.mc` | Reine Logik: Vorhersage-Vibration (gleitender Mittelwert) |
| `source/HrAlerter.mc` | Reine Logik: Puls-Schwelle mit Hysterese |
| `source/SwimSettings.mc` | Typisierter Zugriff auf App-Properties/Einstellungen |
| `source/SelfTest.mc` | Unit-Tests (`:test`), 10 × Predictor + 10 × HrAlerter |
| `resources/properties.xml` | Properties, Defaults und Garmin-Connect-Settings |
| `resources/strings/`, `resources-deu/strings/` | Texte (Englisch/Deutsch) |
| `docs/superpowers/` | Design-Spec und Umsetzungsplan |
| `docs/index.html`, `docs/styles.css`, `docs/app.js` | Interaktive Design-Website (GitHub Pages) |

### Unit-Tests

Der Test-Build enthält die Unit-Tests; sie brauchen den laufenden Connect-IQ-Simulator:

```bash
KEY="$HOME/developer_key.der"
monkeyc -t -f monkey.jungle -y "$KEY" -o bin/test.prg -d venu445mm
# Connect-IQ-Simulator starten (z. B. über den SDK-Manager/`connectiq`), dann:
monkeydo bin/test.prg venu445mm -t
```

Erwartete Ausgabe: `Ran 20 tests` und `PASSED (passed=20, failed=0, errors=0)`.
Hinweis: `monkeydo` kann auch bei bestandenen Tests mit Exit-Code 1 enden – ausschlaggebend
ist die Ausgabe (`PASSED`).

## Grenzen & Wasser-Test-Checkliste

- **Optischer Puls im Wasser** ist ungenau (Bewegung, Wasser); ein **Brustgurt** liefert
  bessere Werte.
- Die **Vorhersage-Vibration** ist nur so gut wie das konstante Tempo: aus den letzten
  Bahnzeiten wird ein Mittelwert gebildet; bei stark wechselndem Tempo kann sie zu früh
  oder zu spät kommen. Die erste Bahn ohne Historie vibriert nicht.
- **Echte Prüfung auf der Venu 4 im Wasser muss der Nutzer durchführen:**
  - [ ] Bahnerkennung und Bahn-Zählung stimmen mit dem Becken überein
  - [ ] Vibration kommt kurz vor dem Anschlag (Vorlauf passend?)
  - [ ] Puls-Alarm löst bei Überschreiten der Schwelle einmal aus und nicht dauerhaft (Hysterese)
  - [ ] Anzeige ist auf 390 px (4S) und 454 px (45 mm) vollständig lesbar
  - [ ] Aktivität wird beim Beenden gespeichert und ist in Garmin Connect sichtbar
