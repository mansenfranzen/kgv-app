# Projektregeln: KGV-App (Spezifikationsphase)

## 1. Aktuelle Phase: Spec-First

- Dieses Repository befindet sich aktuell in der **Spezifikationsphase**.
- **Schreibe keinen Anwendungscode**, solange die Spezifikation (oder ein konkreter Umsetzungs-Meilenstein) nicht ausdrücklich vom Nutzer freigegeben wurde.
- Fokus aller Sessions ist das gemeinsame, strukturierte Erarbeiten, Schärfen und Prüfen der App-Spezifikation.

## 2. Sprache & Zusammenarbeit

- **Sprache:** Kommunikation und Dokumentation erfolgen auf **Deutsch** (gängige englische Fachbegriffe wie MVP, API, Edge Case, User Journey sind in Ordnung).
- **Keine stillen Annahmen:** Triff bei unklaren Produkt-, Fach- oder Architekturentscheidungen keine stillschweigenden Annahmen. Frage gezielt nach oder vermerke offene Punkte transparent in `docs/spec/open-questions.md`.
- **Dialog-Modus:** Nutze für die dialogorientierte Arbeit an der Spezifikation den Projekt-Skill `spec-workshop` (`.agents/skills/spec-workshop/SKILL.md`).

## 3. Single Source of Truth

- Die gesamte Spezifikation liegt modular unter `docs/spec/` (Einstiegspunkt: `docs/spec/README.md`).
- Lies zu Beginn jeder Spec-Session zuerst den aktuellen Stand der relevanten Dateien unter `docs/spec/` – insbesondere `docs/spec/open-questions.md` und `docs/spec/decisions.md` –, bevor du neue Fragen stellst.
- Halte getroffene Grundsatzentscheidungen in `docs/spec/decisions.md` fest und entferne bzw. markiere geklärte Fragen in `docs/spec/open-questions.md`.

## 4. Git-Konventionen

- Arbeite auf thematischen Branches (z. B. `spec/overview`, `spec/user-journeys` oder `spec/initial`).
- Pushe niemals unaufgefordert direkt auf `main` und führe keine destruktiven Git-Operationen (`push --force`, `reset --hard`) aus.
- Biete am Ende einer Session an, den erarbeiteten Stand sauber zu committen und als Branch/Pull-Request auf GitHub zu sichern.
