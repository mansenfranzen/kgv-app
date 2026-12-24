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

## DEC-005: Arbeitstitel – „BeetGeflüster“ statt „KGV-App“
- **Datum:** 2026-12-24 | **Status:** Akzeptiert | **Module:** `docs/spec/*`, `AGENTS.md`
- **Kontext:** Nach der Neuausrichtung auf einen digitalen Garten-Zwilling für beliebige Gartenbesitzer (`DEC-003`) passte der ursprüngliche Arbeitstitel „KGV-App“ nicht mehr.
- **Entscheidung:** Neuer Arbeitstitel der App in der Spezifikation ist **BeetGeflüster** (ein deutsches Wortspiel auf das dialogische, edukative Konzept). Das Git-Repository `kgv-app` bleibt vorerst unverändert und kann bei Bedarf später umbenannt werden.
- **Begründung:** Transportiert sowohl den Gartenbezug als auch den dialogischen Ansatz („mit dem Garten sprechen“), ohne einen irreführenden Vereinsbezug herzustellen.
- **Verworfene Alternativen:** „KGV-App“ (irreführend), sachliche Arbeitstitel wie „GartenZwilling“ / „GartenKompass“ (zu schlicht).
- **Konsequenzen:** Neue Spec-Dokumente und Überschriften verwenden den Arbeitstitel *BeetGeflüster*.

## DEC-006: Räumliches Gartenmodell – Georeferenzierte 2D-Flächen + Z-Ebenen statt Voll-CAD
- **Datum:** 2026-12-24 | **Status:** Akzeptiert | **Module:** `docs/spec/00-overview.md`, `docs/spec/02-domain-and-data.md`, `docs/spec/03-ux-and-screens.md`
- **Kontext:** Zu klären war, wie detailliert die räumliche Erfassung des Gartens sein soll (reine Liste vs. 2D-Karte vs. 3D/CAD).
- **Entscheidung:** Die Gartenfläche wird exakt auf Geo-Koordinaten gemappt (z. B. nachvollziehbar auf einer Kartenansicht wie Google Maps). Elemente und Bereiche innerhalb des Gartens werden einfach und intuitiv als 2D-Formen (Kreis, Oval, Rechteck, Freiform) angelegt und können optional um eine Höhen- bzw. Z-Ebene (2,5D-Schichtmodell) ergänzt werden. Eine komplexe CAD-/3D-Konstruktionssoftware ist ausdrücklich kein Ziel.
- **Begründung:** Im realen Garten überlagern sich Pflanzen und Strukturen vertikal (z. B. Baumkrone über Bodendeckern/Sträuchern, Hochbeete, mehrstufige Beete, Kräuterspiralen). 2D-Formen plus Z-Ebenen bilden diese Realität fachlich sauber ab, ohne die Bedienbarkeit zu überfrachten.
- **Verworfene Alternativen:** Reine textbasierte Liste ohne Raumbezug (verliert Standort- und Nachbarschaftskontext); ausgewachsene 3D-CAD-Landschaftsarchitektur (zu hohe Einstiegshürde und Entwicklungskomplexität).
- **Konsequenzen:** Das Datenmodell (`02`) benötigt Geo-Geometrien (Polygon/Kreis/Oval/Rechteck) sowie optionale Höhen-/Schichtattribute (Z-Ebene); die UI (`03`) benötigt eine intuitive Karten-/2D-Zeichenoberfläche mit einfacher Höhen-/Ebenen-Zuordnung.
