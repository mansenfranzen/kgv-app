# Projektregeln: KGV-App (Spezifikationsphase)

## 1. Aktuelle Phase: Spec-First

- Dieses Repository befindet sich aktuell in der **Spezifikationsphase**.
- **Schreibe keinen Anwendungscode**, solange die Spezifikation (oder ein konkreter Umsetzungs-Meilenstein) nicht ausdrücklich vom Nutzer freigegeben wurde.
- Fokus aller Sessions ist das gemeinsame, strukturierte Erarbeiten, Schärfen und Prüfen der App-Spezifikation.

## 2. Arbeitsweise: Streng iterativ in kleinen Schleifen

- **Sprache:** Kommunikation und Dokumentation erfolgen auf **Deutsch** (gängige englische Fachbegriffe wie MVP, API, Edge Case, User Journey sind in Ordnung).
- **Ein kleiner Fokus pro Schleife:** Bearbeite immer nur **ein einzelnes, klar abgegrenztes Unterthema** (z. B. nur „Zielgruppe“ oder nur einen konkreten Flow) – niemals ein ganzes Modul auf einmal durchformulieren.
- **Kurzer Dialog-Rhythmus:** Halte Antworten kompakt und stelle pro Runde **maximal 1–2 gezielte Fragen** (idealerweise mit konkreten Optionen und einer Empfehlung). Keine Textwände oder langen Fragenkataloge.
- **Erst spiegeln, dann schreiben:** Fasse das Besprochene kurz in Stichpunkten zusammen und hole ein kurzes Okay ein, bevor du größere Inhalte in `docs/spec/` übernimmst.
- **Keine stillen Annahmen:** Frage bei Unklarheiten nach oder parke Nebenthemen sofort in `docs/spec/open-questions.md`, damit die aktuelle Schleife klein bleibt.
- **Dialog-Modus:** Nutze für jede Spec-Arbeit den Projekt-Skill `spec-workshop` (`.agents/skills/spec-workshop/SKILL.md`).

## 3. Single Source of Truth

- Die gesamte Spezifikation liegt modular unter `docs/spec/` (Einstiegspunkt: `docs/spec/README.md`).
- Lies zu Beginn jeder Spec-Session zuerst `docs/spec/README.md`, `docs/spec/open-questions.md`, `docs/spec/decisions.md` sowie das betroffene Modul, bevor du Fragen stellst.
- Halte getroffene Grundsatzentscheidungen in `docs/spec/decisions.md` fest und entferne bzw. markiere geklärte Fragen in `docs/spec/open-questions.md`.

## 4. Git-Konventionen & Session-Commits

- **Branch-Regel:** Arbeite auf thematischen Branches (z. B. `spec/overview`, `spec/user-journeys`). Pushe niemals unaufgefordert direkt auf `main` und führe keine destruktiven Git-Operationen (`push --force`, `reset --hard`) aus.
- **Verpflichtender Commit nach jeder Session:** Jede Session, in der Dateien geändert wurden, endet mit einem sauberen Git-Commit auf dem aktuellen Arbeitsbranch (und Push auf `origin`, sobald ein Remote-Branch genutzt wird).
- **Commit-Message-Konvention (Conventional Commits):**
  - Betreff: `docs(spec): <prägnante Zusammenfassung der Session>` (bzw. `chore(spec): ...` für Setup-/Regel-Änderungen).
  - Body (kurze Stichpunkte): geänderte Module, neue Entscheidungen (`DEC-XXX`) sowie geklärte oder neu geparkte offene Fragen (`Q-XXX`).
- **Aktiver Session-Abschluss:** Nach jeder abgeschlossenen kleinen Schleife kurz fragen, ob noch eine weitere kleine Runde gedreht oder die Session jetzt committet werden soll. Sobald der Nutzer die Session beendet, führe den Commit direkt mit passender Commit-Message aus.
