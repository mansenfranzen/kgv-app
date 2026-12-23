# KGV-App – Spezifikation (Übersicht)

Dieses Verzeichnis ist die **Single Source of Truth** für die Spezifikation der **KGV-App**. Die Inhalte werden dialogorientiert mit Hilfe des Projekt-Skills `spec-workshop` (`.agents/skills/spec-workshop/SKILL.md`) erarbeitet.

## Modul-Übersicht & Status

| Modul | Datei | Inhalt | Status |
| :--- | :--- | :--- | :--- |
| **00** | [00-overview.md](./00-overview.md) | Vision, Problemstellung, Zielgruppe, Ziele & Nicht-Ziele | Offen |
| **01** | [01-user-journeys.md](./01-user-journeys.md) | Rollen, Kern-User-Journeys & MVP-Scope | Offen |
| **02** | [02-domain-and-data.md](./02-domain-and-data.md) | Glossar, Fachmodell, Entitäten, Zustände & Fachregeln | Offen |
| **03** | [03-ux-and-screens.md](./03-ux-and-screens.md) | Informationsarchitektur, Screens, Interaktionen & Flows | Offen |
| **04** | [04-architecture-nfr.md](./04-architecture-nfr.md) | Systemkontext, Plattform, Sicherheit, NFRs & Risiken | Offen |
| **Log** | [decisions.md](./decisions.md) | Verbindliche Produkt- & Architekturentscheidungen (`DEC-XXX`) | Aktiv |
| **Log** | [open-questions.md](./open-questions.md) | Parkplatz für noch ungeklärte Fragen (`Q-XXX`) | Aktiv |

## Arbeiten mit dieser Spec

1. Starte in Antigravity eine Konversation im Projekt **KGV-App-Spec** – der Fokus liegt pro Runde immer auf **einer kleinen, klar abgegrenzten Schleife** (z. B. ein Unterthema eines Moduls, gern auch mit `/grill-me`).
2. Getroffene Festlegungen werden erst kurz gespiegelt und dann direkt im jeweiligen Modul sowie in [decisions.md](./decisions.md) festgehalten; Nebenthemen wandern nach [open-questions.md](./open-questions.md).
3. **Am Ende jeder Session** werden alle Änderungen auf dem Arbeitsbranch mit einer aussagekräftigen Commit-Message (`docs(spec): ...`) committet und gepusht.
