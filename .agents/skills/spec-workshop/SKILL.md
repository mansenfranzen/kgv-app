---
name: spec-workshop
description: >-
  Use this skill whenever the user wants to work on, refine, review, or expand
  the app specification in a structured dialogue (Spec-Workshop, Anforderungen
  erarbeiten, Produkt- oder Architektur-Spec schreiben, offene Fragen klären).
---

# Spec-Workshop (Dialogorientierte Spezifikation)

Dieser Skill steuert die gemeinsame, schrittweise Erarbeitung der modularen App-Spezifikation unter `docs/spec/`.

## 1. Session-Start (Immer zuerst ausführen)

1. Lies `docs/spec/README.md`, `docs/spec/decisions.md` und `docs/spec/open-questions.md` sowie das Modul, an dem gearbeitet werden soll.
2. Gib eine kurze Status-Zusammenfassung (2–4 Sätze): Was ist bereits abgestimmt, welches Modul ist als Nächstes dran und welche offenen Fragen bestehen aktuell?
3. Schlage den nächsten Themenblock vor oder steige direkt beim Wunschthema des Nutzers ein.

## 2. Regeln für den Dialog

- **Fokussierte Runden:** Stelle pro Antwort **maximal 1 bis 3 konkrete Fragen**. Keine langen Fragenkataloge auf einmal.
- **Optionen mit Empfehlung:** Wo sinnvoll, biete 2–4 klare Optionen an und markiere eine begründete Empfehlung. Das erleichtert Entscheidungen im Dialog enorm.
- **Konstruktiv hinterfragen:** Achte aktiv auf:
  - **Nicht-Ziele** (Was gehört ausdrücklich *nicht* ins MVP?)
  - **Edge Cases & Fehlerfälle** (Was passiert bei fehlenden Rechten, Konflikten, Offline-Nutzung, Abbrüchen?)
  - **Widersprüche** zu früheren Festlegungen in `docs/spec/decisions.md`
  - **Unklare Fachbegriffe** (im Glossar in `02-domain-and-data.md` schärfen)
- **Keine Halluzinationen:** Erfinde keine Anforderungen stillschweigend. Wenn ein Punkt noch nicht spruchreif ist, schlage vor, ihn in `docs/spec/open-questions.md` zu parken.

## 3. Phasenplan der modularen Spec

Arbeite die Module grundsätzlich in dieser Reihenfolge durch (Sprünge sind auf Wunsch des Nutzers jederzeit möglich):

1. **Vision & Rahmen** → `docs/spec/00-overview.md`
   - Ausgangslage, Problemstellung, Zielgruppe, Ziele, Nicht-Ziele, Erfolgskriterien.
2. **Rollen, User-Journeys & MVP-Scope** → `docs/spec/01-user-journeys.md`
   - Benutzerrollen/Personas, wichtigste End-to-End-Abläufe, Abgrenzung MVP vs. spätere Ausbaustufen.
3. **Fachmodell & Daten** → `docs/spec/02-domain-and-data.md`
   - Glossar, zentrale Entitäten, Beziehungen, Lebenszyklen/Zustände, Geschäftsregeln.
4. **UX, Screens & Interaktionen** → `docs/spec/03-ux-and-screens.md`
   - Navigationsstruktur, zentrale Ansichten, kritische Interaktionen, Benutzer-Flows.
5. **Architektur, NFRs & Risiken** → `docs/spec/04-architecture-nfr.md`
   - Plattform/Geräte, Authentifizierung & Berechtigungen, Datenschutz/Sicherheit, Integrationen, Performance/Verfügbarkeit, Risiken.
6. **Querschnitts-Review**
   - Konsistenz zwischen allen Modulen prüfen, verbleibende Einträge in `open-questions.md` klären oder bewusst vertagen, Status in `docs/spec/README.md` aktualisieren.

## 4. Vorlagen & Visualisierungen

- Nutze bei der Strukturierung neuer Inhalte die Vorlagen:
  - [spec-template.md](./resources/spec-template.md) für Spec-Module
  - [decision-template.md](./resources/decision-template.md) für Einträge in `docs/spec/decisions.md`
- Nutze **Mermaid-Diagramme** (`flowchart`, `sequenceDiagram`, `erDiagram`, `stateDiagram-v2`) direkt in den Markdown-Dateien, sobald Abläufe, Datenbeziehungen oder Zustandsübergänge visuell klarer sind als Fließtext.

## 5. Dokumente aktuell halten & Session abschließen

- Aktualisiere nach jedem abgeschlossenen Themenblock (oder auf Zuruf) die betroffene Datei unter `docs/spec/` sowie die Status-Tabelle in `docs/spec/README.md` (`Offen` → `In Arbeit` → `Abgestimmt`).
- Dokumentiere jede wesentliche Produkt- oder Architekturentscheidung mit ID (`DEC-001`, `DEC-002`, ...) in `docs/spec/decisions.md`.
- Pflege neue offene Punkte mit ID (`Q-001`, `Q-002`, ...) in `docs/spec/open-questions.md` und markiere geklärte Fragen als erledigt (mit Verweis auf das Ziel-Dokument oder die Entscheidung).
- Schließe jede Session mit einer kurzen Zusammenfassung ab:
  1. Was wurde neu festgehalten oder geändert?
  2. Welche offenen Fragen warten auf die nächste Runde?
  3. Angebot, den aktuellen Stand zu committen und auf GitHub zu pushen.
