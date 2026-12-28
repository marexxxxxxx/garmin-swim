# Garmin Schwimm-App (Connect IQ)

Eigenständige Garmin-Watch-App (Aktivitäts-App) für das Pool-Schwimmen auf der **Venu 4**.
Während des Trainings zeigt sie die aktuelle **Bahn**, die **verstrichene Zeit**, die
**Reststrecke/Restzeit** gegen ein optionales Ziel und den **Puls**. Zusätzlich vibriert sie
**kurz vor dem Anschlag** (Vorhersage aus den bisherigen Bahnen) und **bei Puls über Schwelle**.

## Features

- Bahn-Nummer, verstrichene Zeit, verbleibende Strecke/Zeit und Puls auf einen Blick
- Vorhersage-Vibration vor dem Anschlag (lernende Bahnzeit, konfigurierbarer Vorlauf)
- Puls-Alarm mit Hysterese gegen Dauer-Vibrieren
- Verschiedene Vibrationsmuster für die Vorhersage (kurz, doppelt, lang), Puls-Alarm mit eigenem Muster
- Einstellungen vor dem Schwimmen wählbar: direkt in der App über die 2 Tasten; zusätzlich
  App-Einstellungen für Garmin Connect/Garmin Express hinterlegt (Anzeige bei Sideload auf
  der echten Uhr prüfen)
- Action-/Aktivitätsaufzeichnung über die native Schwimm-Aufzeichnung

## Pakete in `bin/`

Die Release-Dateien werden nach `bin/` gebaut (nicht im Git eingecheckt):

| Datei | Gerät |
| --- | --- |
| `bin/SwimApp-venu445mm.prg` | Venu 4 45 mm (454 × 454 px) |
| `bin/SwimApp-venu441mm.prg` | Venu 4 41 mm / Venu 4S (390 × 390 px) |
| `bin/SwimApp.iq` | Store-/Upload-Paket (mit lokalem Entwickler-Key signiert; nicht wie eine `.prg` installierbar) |

## Installation über USB (Sideload)

1. Uhr per USB mit dem Computer verbinden.
2. Die passende Datei (`SwimApp-venu445mm.prg` bzw. `SwimApp-venu441mm.prg`) in den
   Ordner `GARMIN/APPS/` der Uhr kopieren.
3. Uhr sicher trennen.
4. Die App auf der Uhr in der App-Liste starten.

## Bedienung

Im Wasser ist der Touchscreen deaktiviert – die Bedienung erfolgt ausschließlich über die
**2 Tasten** (oben = `enter`/Start, unten = `esc`/Zurück).

- **Startbildschirm:** zeigt Titel und `START`.
  - **Obere Taste:** Schwimmen starten (Aufzeichnung startet automatisch).
  - **Untere Taste:** Einstellungsseiten öffnen (Seite 1/7).
- **Einstellungsseiten (1/7 bis 7/7):** eine Einstellung pro Seite.
  - **Obere Taste:** Wert ändern (durch die erlaubten Werte durchschalten; wird sofort
    lokal auf der Uhr gespeichert).
  - **Untere Taste:** nächste Einstellungsseite (nach Seite 7/7 folgt die Seite „Fertig").
- **Seite „Fertig":**
  - **Obere Taste:** zurück zum Startbildschirm.
  - **Untere Taste:** App beenden.
- **Schwimmbildschirm:**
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

## Build & Tests

Voraussetzungen: Connect IQ SDK (`monkeyc` im `PATH`), Developer-Key unter
`/home/user/.Garmin/ConnectIQ/developer_key.der`.

```bash
# Test-Build (Unit-Tests enthalten)
monkeyc -t -f monkey.jungle -y /home/user/.Garmin/ConnectIQ/developer_key.der -o bin/test.prg -d venu445mm

# Release-Builds
monkeyc -r -f monkey.jungle -y /home/user/.Garmin/ConnectIQ/developer_key.der -o bin/SwimApp-venu445mm.prg -d venu445mm
monkeyc -r -f monkey.jungle -y /home/user/.Garmin/ConnectIQ/developer_key.der -o bin/SwimApp-venu441mm.prg -d venu441mm

# Store-/Upload-Paket
monkeyc -e -f monkey.jungle -y /home/user/.Garmin/ConnectIQ/developer_key.der -o bin/SwimApp.iq
```

### Headless-Unit-Tests

Die Selbsttests liegen in `source/SelfTest.mc` und laufen auf einem laufenden
Connect-IQ-Simulator:

```bash
monkeydo bin/test.prg venu445mm -t
```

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
