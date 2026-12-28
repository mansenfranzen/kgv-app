# 01 – Rollen, User-Journeys & MVP-Scope

- **Status:** In Arbeit
- **Letzte Aktualisierung:** 2026-12-28
- **Verwandte Entscheidungen:** `DEC-003`, `DEC-004`, `DEC-005`, `DEC-006`

## 1. Benutzerrollen & Personas

### Benutzerrollen (`DEC-004`)

| Rolle | Phase | Verantwortlichkeiten & Rechte |
| :--- | :--- | :--- |
| **Gartenbesitzer (Owner)** | **MVP** | Legt einen oder mehrere eigene Gärten an, kartiert Fläche & Elemente (2D + Z-Ebenen), pflegt Bestand & zeitlichen Verlauf, verwaltet Gartenziele und führt Dialoge mit dem Garten. |
| **Mit-Gärtner (Editor)** | **Nach MVP** *(im Datenmodell mitgedacht)* | Bearbeitet Inhalte eines geteilten Gartens mit, dokumentiert Maßnahmen/Beobachtungen und stellt Fragen an den Garten (z. B. Partner, Familie). |
| **Helfer / Gast (Read-Only + Fragen)** | **Nach MVP** *(im Datenmodell mitgedacht)* | Sieht Gartenkarte, Bestand und anstehende Pflegehinweise ein und kann Rückfragen stellen, ohne Bestandsdaten zu verändern (z. B. Urlaubsvertretung, Gießhilfe). |

*(Technischer Systembetrieb / Administration ist keine fachliche Nutzungsrolle.)*

### Kern-Personas

#### Persona 1: Lena – die Garten-Einsteigerin
- **Kontext:** Hat frisch einen Kleingarten oder kleinen Hausgarten übernommen; kennt viele bereits vorhandene Pflanzen und Gehölze noch nicht sicher.
- **Ziele:** Möchte ihren Garten Schritt für Schritt naturnah und pflegeleicht entwickeln, grobe Pflegefehler vermeiden und verstehen, *warum* welche Maßnahme sinnvoll ist.
- **Schmerzpunkte:** Überforderung durch Fachbegriffe und widersprüchliche Ratgeber; verliert schnell die Lust, wenn die Ersterfassung zu kompliziert ist.
- **Typische Fragen an BeetGeflüster:** *„Was wächst hier eigentlich und wie erfasse ich es schnell?“*, *„Was sind meine 3 wichtigsten Schritte diesen Monat für einen insektenfreundlichen Garten – und warum?“*

#### Persona 2: Markus – der ambitionierte Hobbygärtner
- **Kontext:** Bewirtschaftet seit Jahren einen vielfältigen Garten mit Obstbäumen, Beerensträuchern, Gemüse-/Hochbeeten, Stauden und mehrschichtigen Bereichen (z. B. Bodendecker unter Bäumen).
- **Ziele:** Möchte den Überblick über artspezifische Schnittzeiten, Folgekulturen, Mischkultur/Verträglichkeiten und Krankheitsverläufe über mehrere Saisons hinweg behalten und sein Wissen gezielt vertiefen.
- **Schmerzpunkte:** Trotz Erfahrung fehlen Detailwissen und lückenlose Erinnerung über Jahre; allgemeine KI-Chats kennen den eigenen Bestand, Boden, Witterung und Historie nicht.
- **Typische Fragen an BeetGeflüster:** *„Was hat heute höchste Priorität gegeben meinem Ziel und dem aktuellen Wetter?“*, *„Warum schneide ich meinen Apfelbaum im Sommer statt im Frühjahr?“*, *„Welche Folgekultur passt nächstes Jahr in Hochbeet 2?“*

## 2. Kern-User-Journeys

### Überblick

| ID | Kern-Journey | Primäre Personas | Zweck |
| :--- | :--- | :--- | :--- |
| **J1** | Garten anlegen & inventarisieren | Lena, Markus | Digitalen Garten-Zwilling niedrigschwellig aufbauen und schrittweise verfeinern |
| **J2** | Maßnahmen ermitteln & Dialog | Lena, Markus | Explizit priorisierte Empfehlungen mit „Warum“-Erklärung abrufen und im Dialog vertiefen |
| **J3** | To-Dos erledigen, Pflege & Verlauf dokumentieren | Lena, Markus | Ausgewählte Maßnahmen abarbeiten sowie Beobachtungen und Verlauf chronologisch festhalten |
| **J4** | Saison- & Entwicklungsplanung | Markus, Lena | Folgekulturen, Mischkultur, Neupflanzungen und mittel-/langfristige Entwicklung planen |
| **J5** | Erkennen & Akuthilfe | Lena, Markus | Unbekannte Pflanzen bestimmen oder Symptome/Krankheiten einordnen und direkt im Bestand sichern |

### J1 – Garten anlegen & inventarisieren *(niedrigschwellig & hybrid)*
- **Auslöser:** Ein Gartenbesitzer (Owner) startet neu mit *BeetGeflüster* oder ergänzt seinen bestehenden Garten um weitere Bereiche/Pflanzen.
- **Ablauf:**
  1. **Minimaler Pflicht-Start:** Nutzer legt einen Garten mit Namen, Geo-Standort bzw. grobem Umriss auf der Karte (`DEC-006`) sowie 1–2 persönlichen Gartenzielen an (z. B. naturnah/insektenfreundlich, hoher Ertrag, pflegeleicht).
  2. **Optionale Standortfaktoren:** Angaben wie Bodenart, Sonnen-/Schattenlage oder Wasserverfügbarkeit können direkt beim Setup oder erst später (auch nebenbei über Rückfragen im Dialog) ergänzt werden.
  3. **Hybride Inventarisierung:** Nutzer kann Bereiche und Pflanzen flexibel erfassen – entweder direkt als einfache 2D-Formen (Kreis, Oval, Rechteck, Freiform) inkl. optionaler Höhen-/Z-Ebene auf der Gartenkarte **oder** zunächst schnell und grob per Dialog/Liste/Foto (z. B. *„Apfelbaum“*, *„unbekannter Strauch“*, *„Hochbeet“*) ohne finale Kartenposition.
  4. **Schrittweise Verfeinerung:** Unverortete oder grob angelegte Einträge lassen sich jederzeit auf der Karte platzieren und um Details (Sorte, Pflanzjahr, Z-Ebene, Fotos, Notizen) anreichern.
- **Ergebnis:** Ein sofort nutzbarer digitaler Garten-Zwilling ohne hohe Einstiegshürde, der über die Zeit immer präziser wird.

### J2 – Maßnahmen ermitteln & Dialog *(„Was steht als Nächstes an?“)*
- **Auslöser:** Der Nutzer möchte wissen, welche Pflege- oder Entwicklungsschritte aktuell am sinnvollsten sind, oder hat eine konkrete situative Frage zu seinem Garten.
- **Ablauf:**
  1. **Expliziter Auslöser:** Der Nutzer klickt gezielt auf eine Aktion zur Maßnahmenermittlung (z. B. *„Maßnahmen ermitteln“*) – alternativ startet er jederzeit einen freien Dialog mit *BeetGeflüster*.
  2. **Kontextbezogene Auswertung:** *BeetGeflüster* berücksichtigt den aktuellen Bestand, die bisherige zeitliche Chronologie, Standortfaktoren, aktuelles/kommendes Wetter sowie die hinterlegten Gartenziele.
  3. **Priorisierte Empfehlungen mit „Warum“:** Vorgeschlagene Maßnahmen werden nach Dringlichkeit/Nutzen priorisiert und enthalten stets eine verständliche Erklärung der biologischen und ökologischen Zusammenhänge (z. B. *warum* jetzt schneiden, mulchen oder noch abwarten).
  4. **Vertiefender Dialog:** Der Nutzer kann zu einzelnen Vorschlägen oder allgemeinen Gartenfragen nachhaken (z. B. Schnitttechnik, Alternativen, fehlende Infos zum Standort nachreichen).
  5. **Übernahme in die To-Do-Liste:** Relevante Vorschläge übernimmt der Nutzer bewusst und selektiv in seine To-Do-Liste (mit Verknüpfung zum jeweiligen Gartenelement bzw. Bereich).
- **Ergebnis:** Konkrete, verstandene nächste Schritte in der eigenen To-Do-Liste – als direkte Brücke in **J3** (Erledigung und Fortschreibung der Chronologie).

### J3 – To-Dos erledigen, Pflege & Verlauf dokumentieren
- **Auslöser:** Der Nutzer setzt eine übernommene oder eigene Maßnahme um, macht eine Beobachtung im Garten (z. B. Austrieb, Blüte, Ernte, Schädlingsbefall) oder möchte die Entwicklung seines Gartens über die Zeit nachvollziehen.
- **Ablauf:**
  1. **Weg 1 – To-Do abhaken:** Der Nutzer erledigt eine Maßnahme aus der To-Do-Liste (aus **J2**, **J4** oder selbst angelegt). Die erledigte Maßnahme wird automatisch mit Datum am zugehörigen Gartenelement bzw. Bereich in der zeitlichen Chronologie hinterlegt und lässt sich optional um eine kurze Notiz, Abweichung oder ein Foto ergänzen.
  2. **Weg 2 – Spontan dokumentieren:** Unabhängig von To-Dos kann der Nutzer jederzeit direkt am Element (oder schnell über den Dialog) freie Beobachtungen, Fotos, Ernten oder spontan durchgeführte Maßnahmen protokollieren – sowie eigene manuelle To-Dos anlegen.
  3. **Chronologie & Zeit-Animation erleben:** Pro Element und für den gesamten Garten entsteht eine lückenlose Historie über Monate, Saisons und Jahre. Über eine **Zeit-Animation / Zeitraffer-Ansicht** lässt sich die chronologische Veränderung des Gartens (optional bis in geplante Zeiträume aus **J4**) visuell abspielen *(Einordnung MVP vs. Backlog in Abschnitt 3)*.
- **Ergebnis:** Der digitale Garten-Zwilling bleibt im Alltag mühelos aktuell und liefert die unverzichtbare historische Datengrundlage für zukünftige Empfehlungen in **J2** und Planungen in **J4**.

### J4 – Saison- & Entwicklungsplanung *(mit Planungsmodus)*
- **Auslöser:** Der Nutzer plant Veränderungen für kommende Saisons – etwa Folgekulturen/Fruchtfolge auf Beeten, Neupflanzungen, Mischkultur oder die schrittweise Umgestaltung Richtung Gartenziel (z. B. naturnäher/insektenfreundlicher).
- **Ablauf:**
  1. **Planungsmodus aktivieren:** Der Nutzer schaltet bewusst in den **Planungsmodus**, sodass geplante Änderungen klar vom aktuellen Ist-Bestand getrennt bleiben.
  2. **Änderungen skizzieren & vormerken:** Auf der Gartenkarte bzw. am Beet legt der Nutzer geplante Folgekulturen, neue Pflanzen oder umgestaltete Bereiche (2D + optionale Z-Ebene) mit einem Ziel-Zeitraum (z. B. *Frühjahr 2027*) und dem Status **„Geplant“** an.
  3. **Dialogische Prüfung & „Warum“-Beratung:** Im Dialog prüft *BeetGeflüster* die Planung gegen Bestand, bisherige Chronologie (z. B. Vorjahreskultur), Standortfaktoren und Gartenziele – warnt bei ungünstiger Fruchtfolge oder Unverträglichkeiten, schlägt Alternativen vor und erklärt die biologischen Zusammenhänge.
  4. **Übergang in Umsetzung & Bestand:** Aus der Planung können vorbereitende To-Dos für **J3** entstehen (z. B. Saatgut besorgen, Beet vorbereiten). Bei tatsächlicher Umsetzung wird ein geplantes Element nahtlos in den aktiven Ist-Bestand und die zeitliche Chronologie überführt.
- **Ergebnis:** Durchdachte, nachvollziehbare Saison- und Entwicklungspläne, die ohne Verfälschung des Ist-Bestands getestet und später sauber in die Realität übernommen werden.

### J5 – Erkennen & Akuthilfe
- **Auslöser:** Der Nutzer steht vor einer unbekannten Pflanze (*„Was wächst hier eigentlich?“*) oder bemerkt akute Symptome, Schäden bzw. Schädlinge (*„Was hat meine Pflanze?“*).
- **Ablauf:**
  1. **Foto & Beschreibung erfassen:** Der Nutzer lädt ein oder mehrere Fotos hoch und/oder beschreibt das Merkmal bzw. Problem – entweder frei oder direkt am betroffenen Gartenelement.
  2. **Dialogische Einordnung mit transparenter Unsicherheit:** Unter Einbezug von Gartenkontext, Standortfaktoren und Chronologie nennt *BeetGeflüster* die wahrscheinlichsten Arten bzw. Ursachen, weist ehrlich auf Unsicherheiten und mögliche Verwechslungsgefahren (z. B. giftige Pflanzen) hin und stellt bei Bedarf 1–2 gezielte Rückfragen (z. B. Blattunterseite, Geruch, Verlauf).
  3. **Rückfluss bei Pflanzenerkennung:** Die bestimmte Pflanze lässt sich mit einem Klick als neuer Bestandseintrag anlegen oder verfeinert einen zuvor grob erfassten Eintrag (z. B. *„unbekannter Strauch“*) – inklusive optionaler Verortung auf der Gartenkarte.
  4. **Rückfluss bei Symptomen & Akuthilfe:** Foto und Befund werden direkt in der **Element-Chronologie** gespeichert. Vorgeschlagene naturnahe Handlungsoptionen enthalten eine verständliche „Warum“-Erklärung sowie den klaren Hinweis, dass es sich nicht um eine rechtsverbindliche Pflanzenschutz-Freigabe handelt, und können selektiv in die **To-Do-Liste** übernommen werden. *(Automatisch vorgeschlagene Nachbeobachtungs-To-Dos wie „In 5 Tagen erneut prüfen“ sind als spätere Ausbaustufe nach dem MVP vorgemerkt.)*
- **Ergebnis:** Einsteiger wie *Lena* bauen ihren Garten-Zwilling ohne Fachwissen sicher aus; akute Probleme werden naturnah, nachvollziehbar und lückenlos im Verlauf dokumentiert.

## 3. MVP-Scope vs. Spätere Ausbaustufen

### Im MVP enthalten

- _Noch offen_

### Bewusst nach dem MVP (Backlog)

- _Noch offen_

## 4. Randfälle & Grenzen

_Noch zu erarbeiten im Spec-Workshop._

## 5. Offene Punkte

Siehe [open-questions.md](./open-questions.md).
