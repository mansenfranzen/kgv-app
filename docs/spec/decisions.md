# Decision Log (`DEC-XXX`)

Vorlage: `.agents/skills/spec-workshop/resources/decision-template.md`

## DEC-001: Modulare Spec-Struktur & Spec-First-Setup
- **Datum:** 2026-12-23 | **Status:** Akzeptiert | **Module:** `docs/spec/*`, `AGENTS.md`
- **Entscheidung:** Modulare Spec unter `docs/spec/` statt Einzeldatei; kein Anwendungscode vor Freigabe; kleine Schleifen mit verpflichtendem Session-Commit.
- **Verworfene Alternative:** Einzeldatei `docs/SPEC.md` (schlechter skalierbar für thematische Reviews).

## DEC-002: Geführter Pfad mit Checkliste, Historie & Fokus-Moderation
- **Datum:** 2026-12-23 | **Status:** Akzeptiert | **Module:** `docs/spec/progress.md`, `AGENTS.md`, `SKILL.md`
- **Entscheidung:** Zentrale Checkliste (`00.1`–`05.3`), „Hier weitermachen“-Stand und Session-Historie in `docs/spec/progress.md`; Agent parkt Abschweifungen in `open-questions.md` und weicht nur mit explizitem Grund ab.
- **Verworfene Alternative:** Freies Brainstorming pro Session (höheres Risiko für Lücken und Abschweifen).

## DEC-003: Produktfokus – Digitaler Garten-Zwilling statt Vereinsverwaltung
- **Datum:** 2026-12-24 | **Status:** Akzeptiert | **Module:** `docs/spec/00-overview.md`
- **Kontext:** Der Arbeitstitel „KGV-App“ legte eine Vereinsverwaltungs-Software für Kleingartenvereine nahe.
- **Entscheidung:** Die App richtet sich an individuelle Gartenbesitzer (Kleingärten sowie beliebige andere Gärten) als digitaler Zwilling zur Inventarisierung, dialogbasierten Pflegebegleitung und Vermittlung von Naturzusammenhängen – nicht an Kleingartenvereine.
- **Begründung:** Das reale Kernproblem liegt in der Pflege, Planung und dem Verständnis des eigenen vielfältigen Gartens, nicht in der Vereinsbürokratie.
- **Verworfene Alternativen:** Vereinsverwaltungs-App für KGV-Vorstände (verfehlt das eigentliche Nutzungsziel).
- **Konsequenzen:** Fachmodell, User-Journeys und Architektur werden auf persönliche Gärten, Pflanzen/Objekte, Standortkontext, Ziele und dialogische/edukative Interaktion ausgerichtet; Vereinsfunktionen sind Out of Scope.

## DEC-004: Nutzungsmodell – Multi-User-Produkt mit Perspektive für gemeinsame Gärten
- **Datum:** 2026-12-24 | **Status:** Akzeptiert | **Module:** `docs/spec/00-overview.md`, `docs/spec/02-domain-and-data.md`, `docs/spec/04-architecture-nfr.md`
- **Kontext:** Zu klären war, ob die App ein reines Privat-Tool für den Initiator bleibt oder für weitere Nutzer sowie gemeinsame Gartenpflege geöffnet werden soll.
- **Entscheidung:** Die App wird als öffentliches Multi-User-Produkt konzipiert, in dem viele Nutzer eigene Gärten verwalten können. Das gemeinsame Arbeiten mehrerer Nutzer am selben Garten (Pflegen & Fragen stellen) wird nach dem MVP als Ausbaustufe vorgesehen, aber bereits im Datenmodell und in der Architektur mitgedacht.
- **Begründung:** Ein Multi-User-Ansatz ermöglicht langfristige Nutzbarkeit für die breite Zielgruppe; das frühe Mitdenken gemeinsamer Gärten (n:m-Beziehung Nutzer ↔ Garten) vermeidet teure Umbauten nach dem MVP.
- **Verworfene Alternativen:** Reines Single-User-Privatprojekt (schränkt spätere Öffnung und kollaborative Nutzung unnötig ein); vollwertige Kollaboration bereits im MVP (unnötige Komplexität für die erste Version).
- **Konsequenzen:** Auth und Mandantentrennung pro Nutzer sind erforderlich; Gärten sollten nicht starr an genau einen Benutzer gekoppelt, sondern erweiterbar für mehrere Mitglieder modelliert werden.
