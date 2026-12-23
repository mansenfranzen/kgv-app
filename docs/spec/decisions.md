# Decision Log (Entscheidungen)

Hier werden alle verbindlichen Produkt-, Fach- und Architekturentscheidungen der **KGV-App** fortlaufend dokumentiert (`DEC-001`, `DEC-002`, ...). Vorlage: `.agents/skills/spec-workshop/resources/decision-template.md`.

---

## DEC-001: Modulare Spezifikationsstruktur und Spec-First-Setup

- **Datum:** 2026-12-23
- **Status:** Akzeptiert
- **Betroffene Module:** Alle (`docs/spec/*`)

### Kontext

Vor Beginn der eigentlichen App-Entwicklung soll eine fundierte Spezifikation dialogorientiert im Browser mit Antigravity erarbeitet und im GitHub-Repository versioniert werden.

### Entscheidung

Die Spezifikation wird modular unter `docs/spec/` aufgebaut (Überblick, User-Journeys, Fachmodell, UX/Screens, Architektur/NFRs sowie `decisions.md` und `open-questions.md`). Begleitet wird der Prozess durch immer aktive Leitplanken in `AGENTS.md` und den Projekt-Skill `.agents/skills/spec-workshop/SKILL.md`.

### Begründung

Einzelne Themenblöcke lassen sich gezielt in kompakten Sessions bearbeiten, sauber im PR prüfen und später bei Bedarf direkt als Referenz für die Umsetzung nutzen.

### Verworfene Alternativen

- **Einzeldatei `docs/SPEC.md`:** Für den Einstieg etwas kompakter, wird aber bei wachsender App-Spezifikation schnell unübersichtlich und erschwert themenbezogene Reviews.

### Konsequenzen & Folgeaufgaben

- Jede Spec-Session startet mit einem kurzen Abgleich von `docs/spec/README.md`, `decisions.md` und `open-questions.md`.
- Die Erarbeitung erfolgt streng iterativ in kleinen Schleifen (ein klar abgegrenztes Unterthema, 1–2 Fragen pro Runde, erst spiegeln, dann schreiben).
- Jede Session mit Änderungen endet mit einem sauberen Commit inkl. sprechender Commit-Message (`docs(spec): ...`) auf dem Arbeitsbranch.
- Anwendungscode wird erst geschrieben, wenn die relevanten Spec-Module abgestimmt sind.

---

## DEC-002: Geführter Spec-Pfad mit Checkliste, Session-Historie und Fokus-Moderation

- **Datum:** 2026-12-23
- **Status:** Akzeptiert
- **Betroffene Module:** Alle (`docs/spec/progress.md`, `AGENTS.md`, `.agents/skills/spec-workshop/SKILL.md`)

### Kontext

Die Spec entsteht über viele kurze, zeitlich getrennte Sessions. Ein einfacher Einstieg (*„bitte weitermachen“*) und Schutz vor Themen-Abschweifungen sind entscheidend, damit die Spezifikation konsistent und ohne Reibungsverlust voranschreitet.

### Entscheidung

Mit `docs/spec/progress.md` wird eine zentrale Fortschritts-Checkliste (Punkte `00.1` bis `05.3`), ein expliziter „Hier weitermachen“-Stand und eine chronologische Session-Historie eingeführt. Der Agent moderiert den Dialog aktiv entlang dieser Checkliste, parkt Abschweifungen in `open-questions.md` und weicht nur bei explizitem, gut begründetem Anlass ab.

### Begründung

Jede neue Konversation kann sofort ohne Aufwärmphase fortsetzen, der Gesamtfortschritt bleibt jederzeit sichtbar und späte Detaildiskussionen blockieren keine frühen Grundsatzentscheidungen.

### Verworfene Alternativen

- **Freies, unmoderiertes Brainstorming pro Session:** Führt leicht zu Lücken, Wiederholungen und vorzeitigen Detaildiskussionen über UI oder Technik.

### Konsequenzen & Folgeaufgaben

- Vor jedem Session-Commit wird `docs/spec/progress.md` (Checkliste, nächster Schritt und Session-Historie) verpflichtend aktualisiert.
- Bewusste Abweichungen vom Checklisten-Pfad werden kurz begründet und dokumentiert.
