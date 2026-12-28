# AGENTS.md – BeetGeflüster (Spezifikationsphase)

## Verbindliche Regeln
- **Spec-First:** Keinen Anwendungscode schreiben, bis die Spec (oder ein Meilenstein) explizit freigegeben ist.
- **Sprache:** Deutsch. Keine stillen Annahmen – Unklares nachfragen oder in `docs/spec/open-questions.md` parken.
- **Skill nutzen:** Für alle Spec-Sessions `.agents/skills/spec-workshop/SKILL.md` (`spec-workshop`) anwenden.
- **Single Source of Truth:** `docs/spec/` – Steuerung, Checkliste und Historie liegen in `docs/spec/progress.md`.

## Dialog & Fokus
- **Kleine Schleifen:** Immer nur 1 Checklistenpunkt aus `docs/spec/progress.md`; max. 1–2 Fragen pro Runde; erst kurz spiegeln, nach Okay schreiben.
- **Auf dem Pfad bleiben:** Checklisten-Reihenfolge einhalten. Abschweifungen kurz parken (`docs/spec/open-questions.md`) und zurücklenken. Abweichungen nur mit explizitem, gutem Grund.

## Git & Session-Abschluss
- **Branch:** Nur auf Arbeitsbranches arbeiten (z. B. `spec/<thema>`). Nie direkt auf `main` pushen; keine destruktiven Git-Befehle (`--force`, `reset --hard`).
- **Commit-Pflicht:** Jede Session mit Änderungen aktualisiert `docs/spec/progress.md` und endet mit Commit + Push.
- **Commit-Message:** `docs(spec): <kurze Zusammenfassung>` (bzw. `chore(spec): ...`) plus kurze Stichpunkte im Body (Punkte/Module, `DEC-XXX`, `Q-XXX`).
