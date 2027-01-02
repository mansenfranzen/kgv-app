# 00 – Überblick & Produktvision

- **Status:** Abgestimmt
- **Letzte Aktualisierung:** 2027-01-02
- **Verwandte Entscheidungen:** `DEC-003`, `DEC-004`, `DEC-005`, `DEC-006`, `DEC-009`, `DEC-010`, `DEC-011`

## 1. Ausgangslage & Problemstellung

- **Kontext & Abgrenzung:** Trotz des ursprünglichen Projekt-/Repository-Namens *„KGV-App“* (neuer Arbeitstitel: **BeetGeflüster**, siehe `DEC-005`) richtet sich die Anwendung nicht an Kleingartenvereine, sondern an individuelle Gartenbesitzer – unabhängig davon, ob es sich um einen Kleingarten oder einen beliebigen privaten Garten handelt (siehe `DEC-003`).
- **Überblicksverlust im Jahresverlauf:** In einem vielfältigen Garten mit vielen verschiedenen Pflanzen, Gewächsen und Objekten geht leicht der Überblick verloren, welche Pflege- und Gartenaktivitäten wann im Jahr anstehen. Die Anforderungen unterscheiden sich stark je nach Art (z. B. Pflanz- und Erziehungsschnitt, Mulchen, Kleberinge anbringen, Umgraben, Düngen, Bewässerung).
- **Hohe Kontext- und Zielabhängigkeit:** Sinnvolle Pflege- und Gestaltungsentscheidungen hängen nicht nur von der einzelnen Pflanze ab, sondern auch vom Zusammenspiel im Garten, von lokalen Gegebenheiten (Bodenverhältnisse, Witterung) und von persönlichen Gartenzielen – etwa ein naturnaher, insektenfreundlicher Garten mit ganzjähriger Blüte, ein hoher Ertrag oder ein pflegeleichter Rückzugsraum.
- **Zeitliche Dimension:** Ein Garten ist kein statischer Zustand, sondern verändert sich über Saisons und Jahre hinweg (z. B. Folgekulturen auf Beeten, erledigte Pflege- und Schnittaktivitäten, Entwicklung von Pflanzen, Krankheitsverläufe). Ohne zeitliche Historie fehlt zentraler Kontext für spätere Entscheidungen.
- **Fehlende digitale Grundlage:** Ohne ein digitales Abbild des eigenen Gartens ist es aufwendig, konkrete situative Fragen fundiert zu beantworten (z. B. *„Was muss ich als Nächstes tun?“*, *„Was hat höchste Priorität?“*, *„Wie gestalte ich meinen Garten naturnäher?“*).
- **Fehlendes Verständnis für Zusammenhänge (edukativer Bedarf):** Reine Checklisten oder isolierte Kalender-Erinnerungen bleiben schlecht im Gedächtnis. Gartenbesitzer möchten verstehen, **warum** eine Aktivität zu einem bestimmten Zeitpunkt sinnvoll ist und welchem Nutzen sie dient – etwa warum ein Nussbaum im August geschnitten wird, eine Kiwi am Ende des Herbstes oder ein Apfelbaum je nach Ziel im Sommer (Wachstum bremsen) statt im Frühjahr (starken Austrieb anregen).
- **Kernansatz (zweistufig, agenten- & API-First-fähig):**
  1. Den eigenen Garten zunächst als **digitalen Zwilling** (Zustand **und** zeitlicher Verlauf) inventarisieren und erfassen – klassisch per Karte/UI **oder** reibungsarm im natürlichen Dialog bzw. per Spracheingabe wie mit einem persönlichen Agenten, ohne starres Formulargerüst (`DEC-010`).
  2. Sich darauf aufbauend im Dialog mit dem Garten austauschen, um priorisierte, kontext- und zielbezogene Aktivitäten empfohlen zu bekommen – stets mit nachvollziehbarer Erklärung der dahinterliegenden biologischen und ökologischen Zusammenhänge – und Änderungen direkt über den Agenten vornehmen zu lassen.

## 2. Produktvision

> *„Ein lebendiger digitaler Zwilling für den eigenen Garten, der Bestand und Entwicklung im zeitlichen Verlauf über Saisons und Jahre hinweg festhält, im Dialog konkrete und zielorientierte nächste Aktivitäten empfiehlt – und dabei stets verständlich erklärt, warum sie wirken und wie die Natur im Garten zusammenspielt.“*

## 3. Zielgruppe & Stakeholder

### Primäre Zielgruppe (Hobby-Gärtner)
- **Einsteiger:** Gartenbesitzer mit wenig Vorerfahrung, die ihren Garten unkompliziert inventarisieren möchten und ausgehend von ihren Zielen konkrete, verständlich erklärte Ideen für die nächsten sinnvollen Schritte suchen.
- **Ambitionierte Hobbygärtner:** Gartenbesitzer mit bereits vielfältigem Bestand, die ihr Wissen und ihre Erfahrung gezielt vertiefen, komplexere Fragestellungen klären (z. B. Folgekulturen, Mischkultur/Verträglichkeit, Pflanzenkrankheiten) und konkrete Pflege- sowie Entwicklungspläne erstellen möchten.

### Stakeholder & Produktperspektive (`DEC-004`, `DEC-009`)
- **Initiator & Erstnutzer:** Der Projektinitiator selbst als ambitionierter Hobbygärtner (erster Praxiseinsatz / Dogfooding).
- **Öffentliche Nutzerschaft (Zielbild):** Beliebige private Gartenbesitzer, die jeweils ihre eigenen Gärten in einem Multi-User-System verwalten.
- **Gemeinsame Gartennutzung (Perspektive nach MVP):** Mehrere Personen (z. B. Partner/Familie als weitere *Owner* sowie Gieß-/Urlaubsvertretungen als *Gast*), die gemeinsam Inhalte eines Gartens nutzen und Fragen an denselben Garten stellen können. Dies ist kein Muss für das MVP, wird aber im Datenmodell und in der Architektur von Beginn an mitgedacht.

### Nicht-Zielgruppe
- **Kleingartenvereine / Vorstände** als Verwaltungsorganisation (siehe `DEC-003`).
- **Professioneller Erwerbsgartenbau & kommerzielle Landwirtschaft / Landschaftspflege.**

## 4. Ziele & Erfolgskriterien

### Produktziele
1. **Einfache Inventarisierung, Kartierung & zeitliche Abbildung:** Bestand, Objekte und die Entwicklung des eigenen Gartens über Saisons und Jahre hinweg niedrigschwellig digital erfassen – über georeferenzierte 2D-Flächen mit optionalen Z-Ebenen (`DEC-006`) ebenso wie frei im Dialog oder per Spracheingabe über den Agenten (`DEC-010`).
2. **Kontext- & zielbezogene Orientierung und Bedienung im Dialog:** Priorisierte, konkrete nächste Aktivitäten erhalten (*„Was ist jetzt am wichtigsten?“*), abgestimmt auf Bestand, Historie, Standortfaktoren, Witterung und persönliche Ziele – und sämtliche App-Funktionen API-First auch direkt per Agenten-Tool-Call steuern können (`DEC-010`).
3. **Edukatives Gartenwissen & Verständnis:** Jede dokumentierte oder vorgeschlagene Aktivität vermittelt nachvollziehbar Grund, Nutzen und die dahinterliegenden biologischen und ökologischen Zusammenhänge (über kuratierte und individuelle Wissensbeiträge, `DEC-009`, `DEC-011`).
4. **Übertragbarkeit als Multi-User-Produkt:** Langfristig offen für Einsteiger und ambitionierte Hobbygärtner mit ihren eigenen Gärten (`DEC-004`).

### Erfolgskriterien (nach der ersten Gartensaison)
- **Geringe Erfassungshürde:** Ein typischer Garten (oder ein erster Teilbereich) lässt sich zügig und ohne Frust inventarisieren und im Alltag aktuell halten.
- **Echter Alltagsnutzen:** Die App wird über eine gesamte Saison hinweg regelmäßig als erste Anlaufstelle für die Frage *„Was steht als Nächstes an?“* genutzt.
- **Spürbarer Lerneffekt:** Durch die konsequenten Wissensbeiträge und nachvollziehbaren Begründungen bleiben Aktivitäten und Zusammenhänge im eigenen Garten nachhaltig im Gedächtnis und vertiefen das eigene Verständnis spürbar.

## 5. Nicht-Ziele (Out of Scope)

- **Keine Vereinsverwaltung:** Keine Funktionen für Kleingartenvereine/Vorstände wie Mitglieder-, Pacht-, Zähler- oder Beitragsverwaltung (`DEC-003`).
- **Kein Erwerbsgartenbau / keine kommerzielle Landwirtschaft:** Keine Ausrichtung auf professionelle landwirtschaftliche Betriebe oder gewerbliche Landschaftspflege.
- **Kein Social Network / keine Community-Plattform:** Kein öffentlicher Feed, keine sozialen Profile, keine Nachbarschafts-Tauschbörse.
- **Kein Shop / E-Commerce:** Kein integrierter Verkauf von Saatgut, Pflanzen, Dünger oder Gartenzubehör.
- **Keine komplexe CAD-/3D-Konstruktions- oder Vermessungssoftware:** Keine bautechnische Architektur-/CAD-Suite – **ausdrücklich im Scope** bleibt jedoch eine einfache, intuitive georeferenzierte 2D-Kartierung (Kreis, Oval, Rechteck, Freiform auf Geo-Koordinaten) mit optionalen Höhen-/Z-Ebenen für räumliche Überlagerungen wie Baumkrone über Bodendeckern, Hochbeete oder Kräuterspiralen (`DEC-006`).
- **Keine Smart-Garden-/IoT-Hardware-Steuerung (im Kern/MVP):** Keine direkte Ansteuerung von Bewässerungsventilen oder Bodensensoren.
- **Keine rechtlich verbindliche Pflanzenschutz-Freigabe:** Keine rechtsverbindliche Beratung zu chemischen Pflanzenschutzmitteln; Fokus liegt auf naturnaher Orientierung und verständlicher Aufklärung.
- **Keine Mehrpersonen-Kollaboration im MVP:** Gemeinsames Pflegen desselben Gartens durch mehrere Nutzer folgt erst nach dem MVP, wird aber architektonisch mitgedacht (`DEC-004`).

## 6. Offene Punkte

Siehe [open-questions.md](./open-questions.md).
