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

## DEC-007: MVP-Schnitt – Fokus-MVP mit Foto-Erkennung, ohne Karten-Planungsmodus & Zeit-Animation
- **Datum:** 2026-12-28 | **Status:** Akzeptiert | **Module:** `docs/spec/01-user-journeys.md`, `docs/spec/02-domain-and-data.md`, `docs/spec/03-ux-and-screens.md`
- **Kontext:** Die Kern-User-Journeys `J1`–`J5` umfassen neben Inventarisierung, Dialog, To-Dos und Chronologie auch anspruchsvolle visuelle und weiterführende Funktionen (Karten-Planungsmodus, 2,5D-Z-Ebenen-Visualisierung, Zeitraffer-Animation, Foto-Erkennung). Für eine zügig nutzbare erste Version war ein klarer MVP-Schnitt erforderlich.
- **Entscheidung:** Das MVP konzentriert sich auf die Kern-Schleife aus Multi-User/Owner (`DEC-004`), hybrider 2D-Inventarisierung (`J1`), expliziter Maßnahmenermittlung & Dialog inkl. Wetterkontext (`J2`), To-Dos & listenbasierter Chronologie (`J3`) sowie **Foto-Erkennung & Akuthilfe (`J5`)**. **Z-Ebenen (`DEC-006`)** starten im MVP als einfaches optionales Schicht-Attribut am Element (ohne visuelle Karten-Ebenen-Filter). Der umschaltbare **Karten-Planungsmodus (`J4`)**, **visuelle Z-Ebenen-Filter**, die **Karten-Zeit-Animation (`J3`)**, **Mehrpersonen-Kollaboration (`DEC-004`)**, automatische Nachbeobachtungs-To-Dos (`J5`) und proaktive Benachrichtigungen liegen bewusst im Backlog nach dem MVP.
- **Begründung:** Foto-Erkennung und Akuthilfe senken die Einstiegshürde für Einsteiger (*Lena*) massiv und sind mit multimodalen LLMs vergleichsweise schlank umsetzbar. Umgekehrt vermeiden der Verzicht auf komplexe Karten-Modi (Planungsebene, 2,5D-Filter, Zeitraffer) im MVP hohen UI-/Zustandsaufwand, ohne den fachlichen Nutzen (inkl. dialogischer Saisonberatung und Schicht-Kontext) einzuschränken.
- **Verworfene Alternativen:** Schlankes Text-MVP ohne Foto-Erkennung (zu hohe Einstiegshürde bei unbekanntem Pflanzenbestand); Voll-MVP inklusive Karten-Planungsmodus, 2,5D-Kartenfiltern und Zeit-Animation (zu großer initialer Umfang und Risiko verzögerter Praxistauglichkeit).
- **Konsequenzen:** Das Datenmodell (`02`) führt ein einfaches optionales Schicht-Attribut und bereitet Kollaboration sowie Planungsstatus erweiterbar vor; die UI (`03`) fokussiert sich im MVP auf 2D-Karte, Bestands-/Chronologie-Listen, To-Dos und multimodalen Dialog (Text + Foto).

## DEC-008: Datenhaltung – Local-First auf dem Endgerät mit expliziter Cloud-Synchronisation
- **Datum:** 2026-12-28 | **Status:** Akzeptiert | **Module:** `docs/spec/01-user-journeys.md`, `docs/spec/02-domain-and-data.md`, `docs/spec/03-ux-and-screens.md`, `docs/spec/04-architecture-nfr.md`
- **Kontext:** In Kleingärten und Hausgärten ist der Mobilfunkempfang häufig instabil oder nicht vorhanden. Zu klären war, wie stark die Grundfunktionen von einer permanenten Internetverbindung abhängen.
- **Entscheidung:** Alle eigenen statischen und historischen Gartendaten (Inventar, Kartenänderungen, Beobachtungen, Fotos am Element, To-Dos, Chronologie) werden primär **lokal auf dem Endgerät** gespeichert und sind vollständig offline nutzbar. Der lokale Datenstand lässt sich bei bestehender Internetverbindung **explizit** mit der Cloud synchronisieren. Externe Online-Dienste (LLMs für Dialog/Maßnahmenermittlung/Foto-Erkennung, Wetter-APIs, Pflanzendatenbanken) schalten bei vorhandenem Internet zusätzliche Funktionen frei.
- **Begründung:** Gärtner arbeiten draußen direkt am Beet und müssen Beobachtungen, Fotos, neue Elemente oder Kartenänderungen jederzeit zuverlässig und ohne Netzabhängigkeit erfassen können. Eine explizite Cloud-Synchronisation hält die Kontrolle beim Nutzer und ermöglicht dennoch Gerätewechsel, Backup und spätere Kollaboration (`DEC-004`).
- **Verworfene Alternativen:** Reines Online-Only-MVP mit bloßem Fehlerhinweis bei Netzverlust (im realen Gartenalltag bei schlechtem Empfang frustrierend); vollautomatischer Echtzeit-Background-Sync ab Tag 1 (höhere Komplexität ohne zwingenden MVP-Mehrwert).
- **Konsequenzen:** Datenmodell (`02`) benötigt lokal erzeugbare IDs, Zeitstempel und Sync-Metadaten; UI (`03`) benötigt eine klare Online-/Offline-Kennzeichnung für API-Funktionen sowie eine explizite Sync-Aktion; Architektur (`04`) muss lokale Persistenz, Cloud-Sync/Konfliktbehandlung und Offline-Kartenverhalten ausarbeiten (`Q-002`).

## DEC-009: Fachmodell-Schärfungen – Zentralbegriff „Aktivität“, „Warum“-Wissensbasis, 2-Rollen-Modell & 3 Chronologie-Kategorien
- **Datum:** 2027-01-02 | **Status:** Akzeptiert | **Module:** `docs/spec/00-overview.md`, `docs/spec/01-user-journeys.md`, `docs/spec/02-domain-and-data.md`, `docs/spec/03-ux-and-screens.md`
- **Kontext:** Bei der schrittweisen Schärfung des Fachglossars (`02.1`) zeigten sich mehrere Vereinfachungs- und Qualitätschancen gegenüber den ersten Entwürfen in `00` und `01` (u. a. technisches/fragmentiertes Wording *Maßnahme/Maßnahmenvorschlag/To-Do*, überflüssige Editor-Rolle, Bedarf an wiederkehrenden saisonalen Aufgaben, Offline-Grundlagenwissen und klareren Chronologie-Kategorien).
- **Entscheidung:**
  1. **Zentralbegriff „Aktivität“:** *Aktivität* ersetzt durchgängig *Maßnahme*, *Maßnahmenvorschlag* und *To-Do* mit den Zuständen *Vorgeschlagen*, *Offen*, *Erledigt* und *Verworfen*. Im MVP werden sowohl **einmalige** als auch **wiederkehrende** (z. B. jährliche) Aktivitäten mit **flexiblem Zeitfenster** (z. B. *„Anfang Oktober bis Mitte November“*) unterstützt.
  2. **Zweistufiges „Warum“-Wissensmodell:** Neben **individuellen** Dialog-Erklärungen enthält das MVP eine **kuratierte, globale Offline-Wissensbasis** zu Grundlagen (z. B. Wachstumsgesetze, Mulchen, Kompost/Heißrotte, Obstbaumschnitt), die sowohl direkt durchstöberbar als auch kombinierbar an Aktivitäten verlinkt ist.
  3. **2-Rollen-Modell & lokaler Default-Start (Präzisierung zu `DEC-004`/`DEC-008`):** Die Rolle *Mit-Gärtner (Editor)* entfällt; es existieren nur **Owner** (mehrere pro Garten möglich) und **Gast / Helfer** (*Read-Only + Fragen*, nach MVP). Standardstart ist lokal ohne Registrierung; expliziter Cloud-Sync gleicht nach Anmeldung sämtliche Gärten des Kontos inklusive Fotos ab.
  4. **Weitere Glossar-Präzisierungen:** Der Geo-Bezug eines Gartens ist beim Start optional; jeder Garten bildet eine zusammenhängende Fläche; Bereiche sind flach; Elemente gehören zu 0 oder 1 Bereich; es gibt 6 feste Z-Schichten (inkl. *Wurzel-/Zwiebelschicht*, getrennt von Bodenbeschaffenheit als Standortfaktor); Gartenziele & Standortfaktoren vererben 3-stufig (Garten → Bereich → Element); der Garten-Dialog startet im MVP als **1 fortlaufender Dialog pro Garten** (mehrere Threads nach MVP); die Chronologie nutzt genau **3 Kategorien** (*Erledigte Aktivität*, *Beobachtung* inkl. Symptome/Befunde, *Ernte*) und unterstützt rückwirkende/grobe historische Angaben.
- **Begründung:** Ein einheitlicher Lebenszyklus (*Aktivität*) und schlanke Kategorien/Rollen reduzieren kognitive und technische Komplexität erheblich, während wiederkehrende Aktivitäten mit Zeitfenster und die kuratierte Offline-„Warum“-Basis den realen Jahreszyklus im Garten direkt im MVP spürbar besser abdecken.
- **Verworfene Alternativen:** Getrennte Entitäten *Maßnahmenvorschlag* und *To-Do* (künstliche Trennung, technischer/bürohafter Ton); 3-Rollen-Modell inkl. *Editor* (unnötige Zwischenstufe gegenüber mehreren gleichberechtigten Ownern); 5 Chronologie-Kategorien mit separater *Bestandsänderung* und *Symptom/Befund* (Überschneidungen mit Aktivität und Beobachtung).
- **Konsequenzen:** Alle bestehenden Spec-Dokumente (`00`, `01`) werden konsistent auf *Aktivität* und die genannten Präzisierungen aktualisiert; das ER-Modell (`02.2`) und die Lebenszyklen (`02.3`) bauen direkt auf diesem geschärften Glossar auf.
