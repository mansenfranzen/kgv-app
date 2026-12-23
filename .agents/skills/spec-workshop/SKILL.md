---
name: spec-workshop
description: >-
  Use this skill whenever the user wants to work on, refine, review, or expand
  the app specification in a structured dialogue (Spec-Workshop, Anforderungen
  erarbeiten, Produkt- oder Architektur-Spec schreiben, offene Fragen klären).
---

# Spec-Workshop (Dialogorientierte Spezifikation)

Dieser Skill steuert die gemeinsame, schrittweise Erarbeitung der modularen App-Spezifikation unter `docs/spec/`.

## 1. Session-Start (Kurz & fokussiert)

1. Lies `docs/spec/README.md`, `docs/spec/decisions.md` und `docs/spec/open-questions.md` sowie das betroffene Modul.
2. Gib eine **kurze Status-Zusammenfassung (max. 3 Sätze)**: aktueller Stand, offene Punkte und **genau ein konkreter Vorschlag für die nächste kleine Schleife**.
3. Prüfe den aktuellen Git-Branch: Falls `main` aktiv ist, schlage vor dem ersten Schreiben einen passenden Arbeitsbranch (z. B. `spec/<thema>`) vor und lege ihn an.

## 2. Der 4-Schritt-Mikro-Loop (Kleine Schleifen)

Arbeite immer in kurzen, überschaubaren Schleifen statt großer Entwürfe:

1. **Kleinen Fokus vereinbaren:** Pro Schleife nur **ein einzelnes Unterthema** (z. B. „Problemstellung“, „Nicht-Ziele“, „Rolle Vorstand“ oder „Flow: Mitglieder einladen“). Alles, was den Fokus sprengt, sofort als `Q-XXX` in `docs/spec/open-questions.md` parken.
2. **Kurzer Dialog (1–2 Fragen pro Runde):**
   - Stelle pro Antwort **maximal 1 bis 2 konkrete Fragen** (nur in Ausnahmefällen 3).
   - Biete wo sinnvoll **2–3 klare Optionen mit begründeter Empfehlung** an.
   - Halte deine Antworten kurz und gesprächig – keine langen Monologe.
   - Hinterfrage aktiv **Nicht-Ziele**, **Edge Cases**, **Widersprüche** zu `docs/spec/decisions.md` und unklare Begriffe.
3. **Spiegeln & gezielt fortschreiben:**
   - Fasse das Ergebnis der kleinen Runde in 3–6 Stichpunkten zusammen und hol dir ein kurzes Okay.
   - Übernimm danach nur diesen konkret besprochenen Abschnitt in die passende Datei unter `docs/spec/` (inkl. `decisions.md`, `open-questions.md` und Status-Update in `README.md`).
4. **Loop-Check-in:**
   - Zeige kurz in 1–2 Sätzen, was aktualisiert wurde, und frage:
     *„Passt das so – wollen wir noch eine kleine Schleife zu `<nächster Mini-Punkt>` drehen oder die Session jetzt committen?“*

## 3. Phasenplan der modularen Spec

Die Module dienen als grobe Leitplanke – innerhalb jedes Moduls wird in mehreren kleinen Schleifen gearbeitet (Sprünge auf Wunsch des Nutzers sind jederzeit möglich):

1. **Vision & Rahmen** → `docs/spec/00-overview.md`
   - Schleifen z. B.: Problemstellung → Zielgruppe → Produktvision & Ziele → Nicht-Ziele & Erfolgskriterien.
2. **Rollen, User-Journeys & MVP-Scope** → `docs/spec/01-user-journeys.md`
   - Schleifen z. B.: Rollen/Personas → je 1 Kern-User-Journey pro Schleife → MVP vs. Backlog.
3. **Fachmodell & Daten** → `docs/spec/02-domain-and-data.md`
   - Schleifen z. B.: Glossar → Kern-Entitäten & Beziehungen → Zustände/Lebenszyklen → Fachregeln.
4. **UX, Screens & Interaktionen** → `docs/spec/03-ux-and-screens.md`
   - Schleifen z. B.: Navigation → je 1 zentraler Screen/Flow pro Schleife → Geräte & Bedienbarkeit.
5. **Architektur, NFRs & Risiken** → `docs/spec/04-architecture-nfr.md`
   - Schleifen z. B.: Plattform & Systemkontext → Auth & Rechte → Datenschutz/NFRs → Risiken.
6. **Querschnitts-Review**
   - Widerspruchsprüfung über alle Module, Abbau von `open-questions.md`, finale Abnahme.

## 4. Vorlagen & Visualisierungen

- Nutze bei Bedarf die Vorlagen:
  - [spec-template.md](./resources/spec-template.md) für Spec-Module
  - [decision-template.md](./resources/decision-template.md) für Einträge in `docs/spec/decisions.md`
- Nutze **Mermaid-Diagramme** (`flowchart`, `sequenceDiagram`, `erDiagram`, `stateDiagram-v2`) gezielt dort, wo sie einen Ablauf oder ein Datenmodell in einer Schleife klarer machen als Text.

## 5. Session-Abschluss (Verpflichtender Commit)

Sobald der Nutzer eine Session beendet (z. B. *„Reicht für heute“*, *„Committen“*, *„Fertig für diese Runde“*) oder den Check-in mit Commit bestätigt:

1. **Konsistenz prüfen:** Sicherstellen, dass `docs/spec/README.md` (Status: `Offen` / `In Arbeit` / `Abgestimmt`), `docs/spec/decisions.md` (`DEC-XXX`) und `docs/spec/open-questions.md` (`Q-XXX`) zum geänderten Stand passen.
2. **Gezielt committen:** Alle Session-Änderungen auf dem aktuellen Arbeitsbranch (niemals unaufgefordert auf `main`) mit einer sprechenden Commit-Message committen:
   ```text
   docs(spec): <prägnante Zusammenfassung der Session>

   - <Was wurde in welchem Modul ergänzt/geschärft?>
   - <Neue Entscheidungen: DEC-XXX (falls vorhanden)>
   - <Geklärte/neue offene Fragen: Q-XXX (falls vorhanden)>
   ```
3. **Pushen & Abschluss-Überblick:** Den Branch auf `origin` pushen (sofern Remote verbunden) und dem Nutzer kurz melden:
   - Branch & Commit-Message (inkl. Kurz-Hash),
   - geänderte Dateien,
   - konkreter Vorschlag für die nächste kleine Schleife.
