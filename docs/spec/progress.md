# Fortschritt, Checkliste & Session-Historie

Diese Datei steuert den **roten Faden** der Spezifikation. Wenn du eine neue Session mit *„bitte weitermachen“* oder *„fortführen“* startest, liest der Agent zuerst diese Datei und knüpft exakt beim nächsten offenen Punkt an.

## Aktueller Stand („Hier weitermachen“)

- **Aktuelles Modul:** `00-overview.md`
- **Nächster Checklistenpunkt:** `00.1` – Ausgangslage & Kernproblem
- **Letzte Session:** Setup abgeschlossen (noch keine inhaltliche Spec-Session gelaufen)
- **Hinweis für den Einstieg:** Starte direkt mit 1–2 kurzen Fragen zu `Q-001` (Ausgangslage & Kernproblem der KGV-App).

---

## Checkliste (Verbindlicher Spec-Pfad)

Legende: `[ ]` Offen · `[~]` In Arbeit · `[x]` Abgestimmt · `[-]` Bewusst übersprungen (mit Begründung)

### Phase 00 – Überblick & Produktvision (`00-overview.md`)
- [ ] `00.1` Ausgangslage & Kernproblem (Was ist heute das Problem?)
- [ ] `00.2` Zielgruppe & Stakeholder (Wer nutzt die App direkt oder indirekt?)
- [ ] `00.3` Produktvision, Ziele & Erfolgskriterien
- [ ] `00.4` Nicht-Ziele (Was ist bewusst *out of scope*?)

### Phase 01 – Rollen, User-Journeys & MVP-Scope (`01-user-journeys.md`)
- [ ] `01.1` Benutzerrollen & Personas
- [ ] `01.2` Kern-User-Journeys (schrittweise, je 1–2 Flows pro Schleife)
- [ ] `01.3` MVP-Abgrenzung vs. spätere Ausbaustufen (Backlog)
- [ ] `01.4` Kritische Randfälle & Fehlerszenarien der Journeys

### Phase 02 – Fachmodell, Glossar & Daten (`02-domain-and-data.md`)
- [ ] `02.1` Fachglossar (einheitliche Begriffe)
- [ ] `02.2` Zentrale Entitäten & Beziehungen (inkl. Mermaid-ER-Diagramm)
- [ ] `02.3` Zustände & Lebenszyklen wichtiger Objekte
- [ ] `02.4` Fachregeln, Pflichtfelder & Validierungen

### Phase 03 – UX, Screens & Interaktionen (`03-ux-and-screens.md`)
- [ ] `03.1` Informationsarchitektur & Hauptnavigation
- [ ] `03.2` Zentrale Screens & Kerninteraktionen (je 1–2 Screens pro Schleife)
- [ ] `03.3` Wichtige Interaktions-Flows (Mermaid-Flowcharts)
- [ ] `03.4` Endgeräte, Bedienbarkeit & Barrierefreiheit

### Phase 04 – Architektur, NFRs & Risiken (`04-architecture-nfr.md`)
- [ ] `04.1` Systemkontext & Plattform-Rahmen
- [ ] `04.2` Authentifizierung, Rollen- & Berechtigungskonzept
- [ ] `04.3` Schnittstellen, Import/Export & Integrationen
- [ ] `04.4` Nicht-funktionale Anforderungen (DSGVO, Sicherheit, Offline/Performance, Betrieb)
- [ ] `04.5` Risiken & kritische Annahmen

### Phase 05 – Querschnitts-Review & Abnahme
- [ ] `05.1` Offene Fragen in `open-questions.md` klären oder bewusst vertagen
- [ ] `05.2` Widerspruchsprüfung über alle Module & Abgleich mit `decisions.md`
- [ ] `05.3` Finale Abnahme der Spec (Freigabe für Umsetzungsplanung)

---

## Session-Historie

Chronologisches Protokoll aller Spec-Sessions (neueste Einträge oben).

| Datum | Session / Fokus | Checkliste | Kurz-Ergebnis & Verweise | Branch / Commit |
| :--- | :--- | :--- | :--- | :--- |
| 2026-12-23 | Initiales Setup | – | Modulares Spec-Setup, Mikro-Loop-Workflow, Checkliste & Fokus-Moderation eingerichtet (`DEC-001`, `DEC-002`). | `spec/setup` |
