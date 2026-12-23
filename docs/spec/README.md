# KGV-App – Spezifikation (Übersicht)

Dieses Verzeichnis ist die **Single Source of Truth** für die Spezifikation der **KGV-App**. Die Inhalte werden dialogorientiert mit Hilfe des Projekt-Skills `spec-workshop` (`.agents/skills/spec-workshop/SKILL.md`) erarbeitet.

## Modul-Übersicht & Status

| Modul | Datei | Inhalt | Status |
| :--- | :--- | :--- | :--- |
| **Pfad** | [progress.md](./progress.md) | **Checkliste, „Hier weitermachen“-Stand & Session-Historie** | Aktiv |
| **00** | [00-overview.md](./00-overview.md) | Vision, Problemstellung, Zielgruppe, Ziele & Nicht-Ziele | Offen |
| **01** | [01-user-journeys.md](./01-user-journeys.md) | Rollen, Kern-User-Journeys & MVP-Scope | Offen |
| **02** | [02-domain-and-data.md](./02-domain-and-data.md) | Glossar, Fachmodell, Entitäten, Zustände & Fachregeln | Offen |
| **03** | [03-ux-and-screens.md](./03-ux-and-screens.md) | Informationsarchitektur, Screens, Interaktionen & Flows | Offen |
| **04** | [04-architecture-nfr.md](./04-architecture-nfr.md) | Systemkontext, Plattform, Sicherheit, NFRs & Risiken | Offen |
| **Log** | [decisions.md](./decisions.md) | Verbindliche Produkt- & Architekturentscheidungen (`DEC-XXX`) | Aktiv |
| **Log** | [open-questions.md](./open-questions.md) | Parkplatz für noch ungeklärte Fragen (`Q-XXX`) | Aktiv |

## Arbeiten mit dieser Spec

1. Starte in Antigravity eine Konversation im Projekt **KGV-App-Spec** einfach mit *„bitte weitermachen“* oder *„fortführen“* (gern auch mit `/grill-me`). Der Agent liest [progress.md](./progress.md) und führt dich entlang der Checkliste in **kleinen Schleifen** weiter.
2. Der Agent hält dich aktiv auf dem aktuellen Checklistenpunkt; Nebenthemen werden in [open-questions.md](./open-questions.md) geparkt, sofern es keinen guten Grund für eine Ausnahme gibt.
3. Getroffene Festlegungen werden kurz gespiegelt und in den Modulen sowie [decisions.md](./decisions.md) festgehalten.
4. **Am Ende jeder Session** werden [progress.md](./progress.md) (Checkliste + Historie) aktualisiert und alle Änderungen mit einer aussagekräftigen Commit-Message (`docs(spec): ...`) auf dem Arbeitsbranch committet und gepusht.
