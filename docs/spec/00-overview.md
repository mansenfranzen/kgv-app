# 00 – Überblick & Produktvision

- **Status:** In Arbeit
- **Letzte Aktualisierung:** 2026-12-24
- **Verwandte Entscheidungen:** `DEC-003`, `DEC-004`

## 1. Ausgangslage & Problemstellung

- **Kontext & Abgrenzung:** Trotz des Arbeitstitels *„KGV-App“* richtet sich die Anwendung nicht an Kleingartenvereine, sondern an individuelle Gartenbesitzer – unabhängig davon, ob es sich um einen Kleingarten oder einen beliebigen privaten Garten handelt (siehe `DEC-003`).
- **Überblicksverlust im Jahresverlauf:** In einem vielfältigen Garten mit vielen verschiedenen Pflanzen, Gewächsen und Objekten geht leicht der Überblick verloren, welche Pflegemaßnahmen wann im Jahr anstehen. Die Anforderungen unterscheiden sich stark je nach Art (z. B. Pflanz- und Erziehungsschnitt, Mulchen, Kleberinge anbringen, Umgraben, Düngen, Bewässerung).
- **Hohe Kontext- und Zielabhängigkeit:** Sinnvolle Pflege- und Gestaltungsentscheidungen hängen nicht nur von der einzelnen Pflanze ab, sondern auch vom Zusammenspiel im Garten, von lokalen Gegebenheiten (Bodenverhältnisse, Witterung) und von persönlichen Gartenzielen – etwa ein naturnaher, insektenfreundlicher Garten mit ganzjähriger Blüte, ein hoher Ertrag oder ein pflegeleichter Rückzugsraum.
- **Zeitliche Dimension:** Ein Garten ist kein statischer Zustand, sondern verändert sich über Saisons und Jahre hinweg (z. B. Folgekulturen auf Beeten, durchgeführte Pflege- und Schnittmaßnahmen, Entwicklung von Pflanzen, Krankheitsverläufe). Ohne zeitliche Historie fehlt zentraler Kontext für spätere Entscheidungen.
- **Fehlende digitale Grundlage:** Ohne ein digitales Abbild des eigenen Gartens ist es aufwendig, konkrete situative Fragen fundiert zu beantworten (z. B. *„Was muss ich als Nächstes tun?“*, *„Was hat höchste Priorität?“*, *„Wie gestalte ich meinen Garten naturnäher?“*).
- **Fehlendes Verständnis für Zusammenhänge (edukativer Bedarf):** Reine Checklisten oder isolierte Kalender-Erinnerungen bleiben schlecht im Gedächtnis. Gartenbesitzer möchten verstehen, **warum** eine Maßnahme zu einem bestimmten Zeitpunkt sinnvoll ist und welchem Nutzen sie dient – etwa warum ein Nussbaum im August geschnitten wird, eine Kiwi am Ende des Herbstes oder ein Apfelbaum je nach Ziel im Sommer (Wachstum bremsen) statt im Frühjahr (starken Austrieb anregen).
- **Kernansatz (zweistufig):**
  1. Den eigenen Garten zunächst als **digitalen Zwilling** (Zustand **und** zeitlicher Verlauf) inventarisieren und erfassen.
  2. Sich darauf aufbauend im Dialog mit dem Garten austauschen, um priorisierte, kontext- und zielbezogene Empfehlungen zu erhalten – stets mit nachvollziehbarer Erklärung der dahinterliegenden biologischen und ökologischen Zusammenhänge.

## 2. Produktvision

_Noch zu erarbeiten im Spec-Workshop._

## 3. Zielgruppe & Stakeholder

### Primäre Zielgruppe (Hobby-Gärtner)
- **Einsteiger:** Gartenbesitzer mit wenig Vorerfahrung, die ihren Garten unkompliziert inventarisieren möchten und ausgehend von ihren Zielen konkrete, verständlich erklärte Ideen für die nächsten sinnvollen Schritte suchen.
- **Ambitionierte Hobbygärtner:** Gartenbesitzer mit bereits vielfältigem Bestand, die ihr Wissen und ihre Erfahrung gezielt vertiefen, komplexere Fragestellungen klären (z. B. Folgekulturen, Mischkultur/Verträglichkeit, Pflanzenkrankheiten) und konkrete Pflege- sowie Entwicklungspläne erstellen möchten.

### Stakeholder & Produktperspektive (`DEC-004`)
- **Initiator & Erstnutzer:** Der Projektinitiator selbst als ambitionierter Hobbygärtner (erster Praxiseinsatz / Dogfooding).
- **Öffentliche Nutzerschaft (Zielbild):** Beliebige private Gartenbesitzer, die jeweils ihre eigenen Gärten in einem Multi-User-System verwalten.
- **Mit-Gärtner am selben Garten (Perspektive nach MVP):** Mehrere Personen (z. B. Partner, Familie, Gieß-/Urlaubsvertretung), die gemeinsam Inhalte eines Gartens pflegen und Fragen an denselben Garten stellen können. Dies ist kein Muss für das MVP, wird aber im Datenmodell und in der Architektur von Beginn an mitgedacht.

### Nicht-Zielgruppe
- **Kleingartenvereine / Vorstände** als Verwaltungsorganisation (siehe `DEC-003`).
- **Professioneller Erwerbsgartenbau & kommerzielle Landwirtschaft / Landschaftspflege.**

## 4. Ziele & Erfolgskriterien

_Noch zu erarbeiten im Spec-Workshop._

## 5. Nicht-Ziele (Out of Scope)

_Noch zu erarbeiten im Spec-Workshop._

## 6. Offene Punkte

Siehe [open-questions.md](./open-questions.md).
