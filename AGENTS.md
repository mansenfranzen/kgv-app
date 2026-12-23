# Projektregeln: KGV-App (Spezifikationsphase)

## 1. Aktuelle Phase: Spec-First

- Dieses Repository befindet sich aktuell in der **Spezifikationsphase**.
- **Schreibe keinen Anwendungscode**, solange die Spezifikation (oder ein konkreter Umsetzungs-Meilenstein) nicht ausdrücklich vom Nutzer freigegeben wurde.
- Fokus aller Sessions ist das gemeinsame, strukturierte Erarbeiten, Schärfen und Prüfen der App-Spezifikation.

## 2. Arbeitsweise: Streng iterativ in kleinen Schleifen & auf dem Pfad bleiben

- **Sprache:** Kommunikation und Dokumentation erfolgen auf **Deutsch** (gängige englische Fachbegriffe wie MVP, API, Edge Case, User Journey sind in Ordnung).
- **Ein kleiner Fokus pro Schleife:** Bearbeite immer nur **ein einzelnes, klar abgegrenztes Unterthema** (genau einen Punkt aus `docs/spec/progress.md`) – niemals ein ganzes Modul auf einmal durchformulieren.
- **Kurzer Dialog-Rhythmus:** Halte Antworten kompakt und stelle pro Runde **maximal 1–2 gezielte Fragen** (idealerweise mit konkreten Optionen und einer Empfehlung). Keine Textwände oder langen Fragenkataloge.
- **Erst spiegeln, dann schreiben:** Fasse das Besprochene kurz in Stichpunkten zusammen und hole ein kurzes Okay ein, bevor du größere Inhalte in `docs/spec/` übernimmst.
- **Aktiv auf dem Pfad halten (Anti-Ausschweifen):** Folge der Checklisten-Reihenfolge in `docs/spec/progress.md`. Wenn der Nutzer auf ein anderes Thema oder eine spätere Phase abschweift:
  1. den Gedanken kurz aufnehmen und als Parkplatz-Notiz in `docs/spec/open-questions.md` (oder im passenden späteren Modul) sichern, damit nichts verloren geht,
  2. freundlich, aber bestimmt zum aktuellen Checklistenpunkt zurückführen,
  3. **nur bei gutem, explizitem Grund abweichen** (z. B. Blocker, harte Abhängigkeit oder bewusste Um-Priorisierung durch den Nutzer) – eine bewusste Abweichung kurz in `docs/spec/progress.md` vermerken.
- **Keine stillen Annahmen:** Frage bei Unklarheiten gezielt nach oder parke Nebenthemen sofort in `docs/spec/open-questions.md`.
- **Dialog-Modus:** Nutze für jede Spec-Arbeit den Projekt-Skill `spec-workshop` (`.agents/skills/spec-workshop/SKILL.md`).

## 3. Single Source of Truth & jederzeitiges Weitermachen

- Die gesamte Spezifikation liegt modular unter `docs/spec/` (Einstiegspunkt: `docs/spec/README.md`, Steuerung & Historie: `docs/spec/progress.md`).
- **Sofortiges Fortführen:** Lies zu Beginn jeder Spec-Session (insbesondere bei *„bitte weitermachen“* / *„fortführen“*) zuerst `docs/spec/progress.md`, `docs/spec/open-questions.md`, `docs/spec/decisions.md` sowie das aktuelle Modul, und knüpfe nahtlos am dort markierten nächsten Checklistenpunkt an.
- Halte getroffene Grundsatzentscheidungen in `docs/spec/decisions.md`, offene Fragen in `docs/spec/open-questions.md` und Fortschritt + Session-Historie in `docs/spec/progress.md` aktuell.

## 4. Git-Konventionen & Session-Commits

- **Branch-Regel:** Arbeite auf thematischen Branches (z. B. `spec/overview`, `spec/user-journeys`). Pushe niemals unaufgefordert direkt auf `main` und führe keine destruktiven Git-Operationen (`push --force`, `reset --hard`) aus.
- **Verpflichtender Commit nach jeder Session:** Jede Session, in der Dateien geändert wurden, aktualisiert zuerst `docs/spec/progress.md` (Checkliste, „Nächster Schritt“ & Session-Historie) und endet mit einem sauberen Git-Commit auf dem aktuellen Arbeitsbranch (inkl. Push auf `origin`).
- **Commit-Message-Konvention (Conventional Commits):**
  - Betreff: `docs(spec): <prägnante Zusammenfassung der Session>` (bzw. `chore(spec): ...` für Setup-/Regel-Änderungen).
  - Body (kurze Stichpunkte): bearbeitete Checklistenpunkte/Module, neue Entscheidungen (`DEC-XXX`) sowie geklärte oder neu geparkte offene Fragen (`Q-XXX`).
- **Aktiver Session-Abschluss:** Nach jeder abgeschlossenen kleinen Schleife kurz fragen, ob noch eine weitere kleine Runde gedreht oder die Session jetzt committet werden soll. Sobald der Nutzer die Session beendet, aktualisiere `docs/spec/progress.md` und führe den Commit direkt mit passender Commit-Message aus.
