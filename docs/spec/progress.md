# Fortschritt, Checkliste & Session-Historie

## Hier weitermachen
- **Modul:** `03-ux-and-screens.md`
- **Nächster Punkt:** `03.1` – Informationsarchitektur & Navigation
- **Einstieg:** Auf Basis der abgeschlossenen Module `00`–`02` (inkl. MVP-Schnitt `DEC-007`, Local-First & expliziter Sync `DEC-008`, zentraler *Aktivität* / *Gartenereignis* / *Wissensbasis* `DEC-009`/`DEC-011` und API-First-Dialog mit Spracheingabe `DEC-010`) die Hauptbereiche, Navigationsstruktur und Einstiegspunkte der App festlegen.

## Checkliste
Legende: `[ ]` Offen · `[~]` In Arbeit · `[x]` Abgestimmt · `[-]` Übersprungen (mit Grund)

### 00 – Überblick (`00-overview.md`)
- [x] `00.1` Ausgangslage & Kernproblem
- [x] `00.2` Zielgruppe & Stakeholder
- [x] `00.3` Produktvision, Ziele & Erfolgskriterien
- [x] `00.4` Nicht-Ziele (Out of Scope)

### 01 – User-Journeys & MVP (`01-user-journeys.md`)
- [x] `01.1` Benutzerrollen & Personas
- [x] `01.2` Kern-User-Journeys (je 1–2 Flows pro Schleife)
- [x] `01.3` MVP vs. Backlog
- [x] `01.4` Randfälle & Fehlerszenarien

### 02 – Fachmodell & Daten (`02-domain-and-data.md`)
- [x] `02.1` Fachglossar
- [x] `02.2` Entitäten & Beziehungen (ER-Diagramm)
- [x] `02.3` Zustände & Lebenszyklen
- [x] `02.4` Fachregeln & Validierungen

### 03 – UX & Screens (`03-ux-and-screens.md`)
- [ ] `03.1` Informationsarchitektur & Navigation
- [ ] `03.2` Zentrale Screens (je 1–2 pro Schleife)
- [ ] `03.3` Interaktions-Flows (Mermaid)
- [ ] `03.4` Endgeräte & Bedienbarkeit

### 04 – Architektur & NFRs (`04-architecture-nfr.md`)
- [ ] `04.1` Systemkontext & Plattform
- [ ] `04.2` Auth, Rollen & Berechtigungen
- [ ] `04.3` Schnittstellen & Integrationen
- [ ] `04.4` NFRs (DSGVO, Sicherheit, Offline/Performance, Betrieb)
- [ ] `04.5` Risiken & Annahmen

### 05 – Review & Abnahme
- [ ] `05.1` `open-questions.md` klären oder vertagen
- [ ] `05.2` Konsistenz-Check über alle Module & `decisions.md`
- [ ] `05.3` Finale Freigabe

## Session-Historie
| Datum | Fokus | Punkte | Ergebnis / Verweise | Branch |
| :--- | :--- | :--- | :--- | :--- |
| 2027-01-02 | Fachmodell (`02`) | `02.4` | Fachregeln & Validierungen in `02-domain-and-data.md` festgelegt (harte Invarianten vs. weiche Realwelt-Hinweise, 3-stufige Vererbungslogik, saison-/kontextbezogene `dismissed`-Sperre, Rollen-/Agenten-Validierung & Sicherheits-/Offline-Grenzen); Modul `02` auf **Abgestimmt** gesetzt (`README.md` aktualisiert). | `spec/02-domain-rules` |
| 2027-01-02 | Fachmodell (`02`) | `02.3` | 4 Zustandsautomaten (Mermaid `stateDiagram-v2`) & Übergangsregeln in `02-domain-and-data.md` ergänzt: Bestandsstatus (`Area`/`GardenElement` inkl. Reaktivierung & expliziter Wahl statt Zwangs-Kaskade), `Activity`/`ActivitySeries` (inkl. automatischer `GardenEvent`- & Folge-Instanz-Erzeugung sowie Undo-Rücknahme), `AgentAction` (`DEC-010`) und `SyncStatus` (`DEC-008`). | `spec/02-domain-lifecycles` |
| 2027-01-02 | Fachmodell (`02`) & Wording (`00`–`02`) | `02.2`, `DEC-011` | ER-Diagramm & Entitäten-Katalog (15 Kern- + 4 Zuordnungsentitäten inkl. `ActivitySeries`, `0..n`-Targets, `AgentAction`, `MediaAsset`/`MediaLink`, 3-stufiger Vererbung & Local-First-Sync-Konvention) in `02-domain-and-data.md` ergänzt; Wording konsistent auf *Wissensbeitrag* (`KnowledgeEntry`) / *Wissensbasis* und *Gartenereignis* (`GardenEvent`) / *Verlauf* in `00`, `01`, `02` & `decisions.md` angepasst. | `spec/02-domain-er-model` |
| 2027-01-02 | Querschnitt (`00`–`02`) | `DEC-010`, `Q-003` | API-First-Design & agentenbasierte Interaktion (Tool-Calling für alle App-Funktionen, abgestufte Schreib-/Lösch-Absicherung, Spracheingabe im MVP / Sprachausgabe im Backlog) in `decisions.md`, `00-overview.md`, `01-user-journeys.md`, `02-domain-and-data.md` & `open-questions.md` verankert. | `spec/api-first-agent-interaction` |
| 2027-01-02 | Fachmodell (`02`) | `02.1` | 13-Begriffe-Fachglossar einzeln durchgesprochen & in `02-domain-and-data.md` festgelegt (`DEC-009`: Zentralbegriff *Aktivität* inkl. Wiederholung/Zeitfenster, kuratierte + individuelle „Warum“-Erklärungen, 2-Rollen-Modell Owner/Gast, 3 Chronologie-Kategorien, 6 Z-Schichten, 3-stufige Standortfaktor-/Ziel-Vererbung); `00-overview.md` & `01-user-journeys.md` konsistent aktualisiert. | `spec/02-domain-glossary` |
| 2026-12-28 | User-Journeys (`01`) | `01.3`, `01.4` | MVP vs. Backlog (`DEC-007`) sowie Randfälle, Lebensende-Historie & Local-First/Offline-Prinzip (`DEC-008`, `Q-002`) in `01-user-journeys.md` festgelegt; Modul `01` abgestimmt. | `spec/01-mvp-and-edge-cases` |
| 2026-12-28 | User-Journeys (`01`) | `01.2` | Alle 5 Kern-User-Journeys (`J1`–`J5`) in `01-user-journeys.md` festgelegt (hybride Inventarisierung, explizite Maßnahmenermittlung → To-Do → Chronologie, Zeit-Animation, Planungsmodus, Erkennen & Akuthilfe). | `spec/01-user-journeys` |
| 2026-12-24 | User-Journeys (`01`) | `01.1` | Benutzerrollen (Owner, Mit-Gärtner, Helfer) & Kern-Personas (*Lena*, *Markus*) in `01-user-journeys.md` festgehalten. | `spec/01-user-journeys` |
| 2026-12-24 | Überblick (`00`) | `00.3`, `00.4` | Vision, Ziele, Erfolgskriterien, Nicht-Ziele & Arbeitstitel *BeetGeflüster* abgeschlossen; Modul `00` abgestimmt (`DEC-005`, `DEC-006`). | `spec/00-overview` |
| 2026-12-24 | Überblick (`00`) | `00.2` | Zielgruppe & Stakeholder sowie zeitliche Dimension in `00-overview.md` ergänzt; `DEC-004` festgehalten, `Q-001` geschlossen. | `spec/00-overview` |
| 2026-12-24 | Überblick (`00`) | `00.1` | Ausgangslage & Kernproblem inkl. edukativem Fokus in `00-overview.md` festgehalten (`DEC-003`). | `spec/00-overview` |
| 2026-12-23 | Setup | – | Modulares Spec-Setup, Mikro-Loop & Checkliste eingerichtet (`DEC-001`, `DEC-002`). | `spec/setup` |
