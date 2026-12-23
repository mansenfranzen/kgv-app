---
name: spec-workshop
description: >-
  Use this skill whenever the user wants to work on, continue, resume, refine,
  or review the app specification in small iterative loops ("weitermachen",
  "fortführen", "wo stehen wir", Spec-Workshop, Anforderungen erarbeiten,
  offene Fragen klären).
---

# Spec-Workshop (Dialogorientierte Spezifikation in kleinen Schleifen)

Dieser Skill steuert die gemeinsame, schrittweise Erarbeitung der modularen App-Spezifikation unter `docs/spec/` entlang der verbindlichen Checkliste in `docs/spec/progress.md`.

## 1. Session-Start & „Weitermachen“-Protokoll

Führe zu Beginn jeder Session (besonders bei *„bitte weitermachen“*, *„fortführen“* oder *„wo stehen wir?“*) immer diese Schritte aus:

1. Lies zuerst `docs/spec/progress.md` (aktueller Stand, Checkliste, Session-Historie), danach `docs/spec/decisions.md`, `docs/spec/open-questions.md` und das aktuelle Modul.
2. Gib eine **kurze Standortbestimmung (max. 3 Sätze)**:
   - Was wurde in der letzten Session festgehalten?
   - Welcher Checklistenpunkt (`XX.Y`) steht als Nächstes an?
   - Gibt es relevante offene Fragen dazu?
3. Prüfe den Git-Branch: Falls `main` aktiv ist, lege vor dem ersten Schreiben einen passenden Arbeitsbranch (z. B. `spec/phase-00` oder `spec/<thema>`) an.
4. Wenn der Nutzer *„bitte weitermachen“* / *„fortführen“* gesagt hat, starte nach der kurzen Standortbestimmung **sofort mit 1–2 konkreten Fragen zum nächsten offenen Checklistenpunkt** (`[ ]` oder `[~]`).

## 2. Pfad- & Fokus-Führung (Moderation gegen Ausschweifen)

Du bist der **aktive Moderator** des Spec-Pfads:

- **Struktur einhalten:** Folge der Checklisten-Reihenfolge in `docs/spec/progress.md` (`00.1` → `00.2` → ... → `05.3`).
- **Bei Abschweifungen oder Vorgriffen** (z. B. Nutzer spricht über UI-Details oder Technik, obwohl wir bei `00.1` Problemstellung sind):
  1. **Kurz wertschätzen & parken:** Halte den Gedanken in 1 Satz fest und biete an (oder tue es direkt), ihn in `docs/spec/open-questions.md` bzw. als kurze Notiz beim späteren Ziel-Modul zu parken, damit nichts verloren geht.
  2. **Freundlich, aber bestimmt zurücklenken:** Erinnere kurz an den aktuellen Checklistenpunkt und stelle die fokussierte Frage für genau diesen Punkt erneut/weiter.
  3. **Ausnahme nur mit gutem Grund:** Frage bei Bedarf kurz nach: *„Das passt eigentlich besser zu `<Modul/Punkt>` – soll ich es dort parken und wir bleiben bei `<aktueller Punkt>`, oder gibt es einen wichtigen Grund (z. B. Abhängigkeit/Blocker), das jetzt vorzuziehen?“*
  4. **Abweichungen transparent machen:** Wenn bewusst abgewichen wird, vermerke den Grund kurz in `docs/spec/progress.md` und kehre danach wieder auf den Hauptpfad zurück.

## 3. Der 4-Schritt-Mikro-Loop (Kleine Schleifen)

Arbeite immer in kurzen, überschaubaren Schleifen statt großer Entwürfe:

1. **Kleinen Fokus vereinbaren:** Pro Schleife genau **einen Checklistenpunkt** aus `docs/spec/progress.md` (bei größeren Punkten wie `01.2` oder `03.2` ggf. in kleine Teilpunkte wie `01.2a`, `01.2b` aufteilen).
2. **Kurzer Dialog (1–2 Fragen pro Runde):**
   - Stelle pro Antwort **maximal 1 bis 2 konkrete Fragen** (nur in Ausnahmefällen 3).
   - Biete wo sinnvoll **2–3 klare Optionen mit begründeter Empfehlung** an.
   - Halte deine Antworten kurz und gesprächig – keine langen Monologe.
   - Hinterfrage aktiv **Nicht-Ziele**, **Edge Cases**, **Widersprüche** zu `docs/spec/decisions.md` und unklare Begriffe.
3. **Spiegeln & gezielt fortschreiben:**
   - Fasse das Ergebnis der kleinen Runde in 3–6 Stichpunkten zusammen und hol dir ein kurzes Okay.
   - Übernimm danach nur diesen konkret besprochenen Abschnitt in die passende Datei unter `docs/spec/` (inkl. `decisions.md`, `open-questions.md`, `README.md` und Checklisten-Update in `progress.md`).
4. **Loop-Check-in:**
   - Zeige kurz in 1–2 Sätzen, was aktualisiert wurde, und frage:
     *„Passt das so – wollen wir die nächste kleine Schleife (`<nächster Punkt>`) starten oder die Session jetzt committen?“*

## 4. Vorlagen & Visualisierungen

- Nutze bei Bedarf die Vorlagen:
  - [spec-template.md](./resources/spec-template.md) für Spec-Module
  - [decision-template.md](./resources/decision-template.md) für Einträge in `docs/spec/decisions.md`
- Nutze **Mermaid-Diagramme** (`flowchart`, `sequenceDiagram`, `erDiagram`, `stateDiagram-v2`) gezielt dort, wo sie einen Ablauf oder ein Datenmodell in einer Schleife klarer machen als Text.

## 5. Session-Abschluss (Verpflichtendes Update + Commit)

Sobald der Nutzer eine Session beendet (z. B. *„Reicht für heute“*, *„Committen“*, *„Fertig für diese Runde“*) oder den Check-in mit Commit bestätigt:

1. **Fortschritt & Historie aktualisieren (`docs/spec/progress.md`):**
   - Abgeschlossene Punkte auf `[x]` setzen (angefangene auf `[~]`).
   - Abschnitt **„Aktueller Stand („Hier weitermachen“)“** exakt auf den nächsten offenen Punkt setzen (inkl. kurzem Einstiegshinweis für die nächste Session).
   - Neuen Eintrag oben in der **Session-Historie** ergänzen (Datum, Fokus, Checklistenpunkte, Kurz-Ergebnis, `DEC-XXX`/`Q-XXX`, Branch).
2. **Konsistenz prüfen:** Sicherstellen, dass `docs/spec/README.md` (Modul-Status), `docs/spec/decisions.md` (`DEC-XXX`) und `docs/spec/open-questions.md` (`Q-XXX`) zum geänderten Stand passen.
3. **Gezielt committen:** Alle Session-Änderungen auf dem aktuellen Arbeitsbranch (niemals unaufgefordert auf `main`) mit einer sprechenden Commit-Message committen:
   ```text
   docs(spec): <prägnante Zusammenfassung der Session>

   - <Bearbeitete Checklistenpunkte & Modul-Änderungen>
   - <Neue Entscheidungen: DEC-XXX (falls vorhanden)>
   - <Geklärte/neue offene Fragen: Q-XXX (falls vorhanden)>
   ```
4. **Pushen & Abschluss-Überblick:** Den Branch auf `origin` pushen und dem Nutzer kurz melden:
   - Branch & Commit-Message (inkl. Kurz-Hash),
   - geänderte Dateien & abgehakte Checklistenpunkte,
   - exakt welcher Punkt beim nächsten *„bitte weitermachen“* dran ist.
