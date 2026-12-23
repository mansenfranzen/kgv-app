---
name: spec-workshop
description: >-
  Structured dialogue for iteratively writing, resuming, or reviewing the app
  spec in small loops ("weitermachen", "fortführen", "wo stehen wir",
  Spec-Workshop, Anforderungen, offene Fragen).
---

# Skill: spec-workshop

Steuert die iterative Spec-Arbeit in `docs/spec/` entlang `docs/spec/progress.md`.

## 1. Session-Start
1. `docs/spec/progress.md`, `docs/spec/decisions.md`, `docs/spec/open-questions.md` und das aktive Modul lesen.
2. Falls Branch `main` aktiv ist: vor dem ersten Schreiben Arbeitsbranch (`spec/<thema>`) anlegen.
3. Max. 2–3 Sätze Standortbestimmung (letzter Stand + nächster Punkt). Bei *„weitermachen“*/*„fortführen“* direkt mit 1–2 Fragen zum nächsten offenen Punkt (`[ ]`/`[~]`) starten.

## 2. Pfad halten (Anti-Ausschweifen)
- Strikte Reihenfolge nach `docs/spec/progress.md` (`00.1` → `05.3`).
- Bei Abschweifungen/Vorgriffen: Gedanken in 1 Satz sichern, in `docs/spec/open-questions.md` (oder Ziel-Modul) parken und bestimmt zum aktuellen Punkt zurücklenken.
- Abweichung nur bei gutem Grund (Blocker/Abhängigkeit/bewusste Nutzer-Entscheidung) nach kurzer Rückfrage; Grund in `docs/spec/progress.md` vermerken.

## 3. Mikro-Loop (4 Schritte)
1. **Fokus:** Genau 1 Checklistenpunkt (große Punkte in `XX.Ya`, `XX.Yb` teilen).
2. **Dialog:** Max. 1–2 gezielte Fragen pro Runde (gern 2–3 Optionen + Empfehlung). Aktiv Nicht-Ziele, Edge Cases und Widersprüche zu `decisions.md` prüfen.
3. **Spiegeln & schreiben:** Ergebnis in 3–5 Stichpunkten spiegeln → nach Okay gezielt in das Modul schreiben (bei Bedarf Mermaid-Diagramme & Vorlagen in `./resources/` nutzen).
4. **Check-in:** Kurz melden, was geändert wurde, und fragen: nächste kleine Schleife oder Session jetzt committen?

## 4. Session-Abschluss (Pflicht bei Änderungen)
1. `docs/spec/progress.md` aktualisieren: Checkliste (`[x]`/`[~]`), Block „Hier weitermachen“, neuer Eintrag oben in der Session-Historie.
2. `docs/spec/README.md` (Status), `docs/spec/decisions.md` (`DEC-XXX`) und `docs/spec/open-questions.md` (`Q-XXX`) synchron halten.
3. Auf Arbeitsbranch committen & pushen:
   ```text
   docs(spec): <prägnante Zusammenfassung>

   - <Checklistenpunkte / geänderte Module>
   - <DEC-XXX / Q-XXX (falls geändert)>
   ```
4. Kurz melden: Branch, Commit-Hash, geänderte Dateien und nächster Punkt.
