# Design: Garmin Schwimm-Anzeige (Connect IQ)

Datum: 2026-12-28
Zielgerät: Garmin **Venu 4** (45 mm = 454×454 px primär, 41 mm = 390×390 px unterstützt)

## Intent & Warum

Der Nutzer findet die eingebaute Garmin-Schwimmanzeige unübersichtlich. Er will das
Schwimmen „komplett über die App" machen: eine eigene Garmin-App, die während des
Pool-Schwimmens klar anzeigt, **welche Bahn** er gerade schwimmt und **wie lange/weit es
noch** ist, und die ihn per **Vibration** warnt — sowohl **kurz vor dem Anschlag** einer
Bahn als auch wenn der **Puls zu hoch** steigt.

## Ziele (PoC)

1. Eigenständige Connect-IQ-Aktivitäts-App (Pool-Schwimmen), die startet, läuft und die
   Aktivität aufzeichnet — als der Bildschirm, der während des Trainings aktiv bleibt.
2. Anzeige: aktuelle **Bahn-Nummer** (groß), **verstrichene Zeit**, **verbleibende
   Zeit/Strecke** (gegen ein vorab gesetztes Ziel) und **Puls**.
3. **Vibration kurz vor dem Anschlag** einer Bahn (Vorhersage) **und** bei
   **Puls über Schwelle**.
4. Lässt sich headless mit `monkeyc` bauen und auf die Venu 4 installieren.

## Nicht-Ziele (PoC)

- Kein vollständiger Trainings-/Intervall-Editor (kommt als Ausbaustufe).
- Keine eigene Schwimm-/SWOLF-Analyse über die native Aufzeichnung hinaus.
- Kein Web-Dashboard (der Nutzer hat entschieden: nur die Uhr, kein `frontend_planerorg`).
- Keine Cloud-Anbindung über das native Garmin Connect hinaus.

## Anti-Ziele

- Native Schwimmaufzeichnung nicht verschlechtern.
- Im Wasser keinen Touchscreen erfordern (Touch ist im Wasser deaktiviert).

## Randbedingungen (Constraints)

- **Sprache/Tooling:** Monkey C, Connect IQ SDK. Das SDK ist **noch nicht installiert**;
  Java 21 ist vorhanden. SDK-Installation ist eine Abhängigkeit und braucht Bestätigung.
- **Umgebung ist headless** (kein `DISPLAY`): der grafische Connect-IQ-Simulator läuft
  hier nicht. Verifikation = `monkeyc`-Build + Code-Review + **Test auf der echten Uhr**.
- **Venu 4:** AMOLED, Elevate Gen 5 Puls (optisch; im Wasser ungenauer, Brustgurt besser),
  5 ATM, 2 Tasten + Touch.
- **Im Wasser nur 2 Tasten** → Einstellungen (Beckenlänge, Ziel, Puls-Schwelle, Vorlauf)
  werden **vor** dem Schwimmen gesetzt (Einstellungen über Garmin Connect oder
  Vor-Schwimmen-Menü auf der Uhr).
- **Vorhersage-Vibration** lernt aus den vorherigen Bahnen (Tempo pro Bahn) und ist nur so
  genau, wie das Tempo konstant ist; Feinabstimmung braucht echte Pooltests.

## Ansätze (Alternativen)

| Ansatz | Trade-off | Entscheidung |
| --- | --- | --- |
| **Connect-IQ-Datenfeld** in nativem Pool-Schwimmen | Standard, geringer Aufwand, behält native Bahnerkennung; aber nur ein Feld, kein „komplett über die App" | verworfen |
| **Eigenständige Watch-App (Aktivität)** | eigene Schwimm-Aktivität, volle Kontrolle über Anzeige; nutzt trotzdem die native Bahn-/Wenden-Erkennung der Uhr | **gewählt** (Nutzer-Entscheid) |

## Umsetzung (gewählter Weg)

- **App-Typ:** Watch App als Aktivität (Pool-Schwimmen), Aufzeichnung über
  `ActivityRecording.createSession` mit Beckenlänge (`:poolLength`).
- **Bahnen:** native Wenden-Erkennung der Uhr (`Activity.Info` Schwimm-Metriken).
- **Anzeige-Layout:** große Bahn-Nummer oben, darunter Zeit und verbleibende Strecke/Zeit,
  unten Puls. Klare Typografie, kontrastreich (AMOLED).
- **Vorhersage-Vibration:** App merkt sich die Zeit pro abgeschlossener Bahn (gleitender
  Mittelwert). Während der aktuellen Bahn vibriert sie bei
  `vorhergesagte_Wendezeit − Vorlauf` (Vorlauf konfigurierbar, Standard ca. 4 s).
- **Puls-Vibration:** `Activity.Info.currentHeartRate` gegen konfigurierbare Schwelle;
  einmaliges Vibrieren beim Überschreiten, mit Hysterese gegen Dauer-Vibrieren.
- **Vibration:** `Attention.vibrate([...])`.
- **Einstellungen:** Beckenlänge, Ziel (Strecke/Zeit), Puls-Schwelle, Vorlauf, Vibrationsmuster.

## Was der Umsetzer klären darf (offen)

- Exakte CIQ-API-Verfügbarkeit der Schwimm-Metriken auf dem CIQ-Level der Venu 4
  (`currentSwimLocation`, `swimSwolf`, Längen-Zähler, `currentHeartRate`).
- Feintuning des Vorhersage-Modells (Vorlauf, gleitender Mittelwert, Sonderfall erste Bahn:
  keine Historie → Standardwert bzw. keine Vorhersage-Vibration).
- Tasten-Navigation (2 Tasten) und Vor-Schwimmen-Einstellmenü.
- SDK-Installation und `monkeyc`-Build-Kommando.

## Verifikation

- `monkeyc`-Build (headless) erfolgreich.
- Reine Logik (Vorhersage-Mathematik, Puls-Hysterese) als testbare Funktion extrahiert,
  wo möglich.
- Code-Review der Akzeptanzkriterien.
- **Echter Test auf der Venu 4 im Wasser durch den Nutzer** (hier nicht möglich).

## Akzeptanzkriterien (Übertrag)

1. App startet als Schwimm-Aktivität und bleibt während des Trainings der aktive Bildschirm.
2. Anzeige: Bahn-Nummer, verstrichene Zeit, verbleibende Zeit/Strecke, Puls.
3. Vibration kurz vor dem Anschlag einer Bahn (Vorhersage) und bei Puls über Schwelle.
