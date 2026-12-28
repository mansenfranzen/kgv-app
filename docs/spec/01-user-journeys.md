# 01 – Rollen, User-Journeys & MVP-Scope

- **Status:** Abgestimmt
- **Letzte Aktualisierung:** 2026-12-28
- **Verwandte Entscheidungen:** `DEC-003`, `DEC-004`, `DEC-005`, `DEC-006`, `DEC-007`, `DEC-008`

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

## 3. MVP-Scope vs. Spätere Ausbaustufen (`DEC-007`)

### Im MVP enthalten

- **Local-First & expliziter Cloud-Sync (`DEC-008`):** Alle eigenen Garten-, Karten-, Foto-, To-Do- und Chronologiedaten werden primär lokal auf dem Endgerät gespeichert und sind vollständig offline nutzbar. Bei bestehender Internetverbindung kann der aktuelle lokale Stand explizit mit der Cloud synchronisiert werden; externe API-Dienste (LLM, Wetter, Pflanzendatenbanken) schalten bei Online-Verbindung Zusatzfunktionen frei.
- **Multi-User & Owner-Rolle (`DEC-004`):** Registrierung/Login (für Cloud-Sync) sowie Verwaltung eines oder mehrerer eigener Gärten in der Rolle *Gartenbesitzer (Owner)*. (Datenmodell und Architektur werden bereits für spätere gemeinsame Gärten vorbereitet.)
- **Hybride Garten-Inventarisierung (`J1`):**
  - Minimaler Pflicht-Start (Gartenname, Geo-Standort bzw. grober Umriss auf der Karte nach `DEC-006`, 1–2 Gartenziele) und optionale Standortfaktoren (Bodenart, Sonne/Schatten, Wasserverfügbarkeit).
  - Flexible Erfassung von Bereichen & Pflanzen entweder direkt als einfache 2D-Formen (Kreis, Oval, Rechteck, Freiform) auf der Karte **oder** schnell per Dialog/Liste/Foto ohne finale Verortung, jederzeit verfeinerbar.
  - **Z-Ebenen (MVP-Schnitt):** Einfaches, optionales Schicht-/Höhen-Attribut am Element (z. B. *Boden / Strauch / Baumkrone / Erhöht*), damit vertikale Überlagerungen fachlich und im Dialog berücksichtigt werden können.
- **Maßnahmenermittlung & dialogische Beratung (`J2`, Basis-Beratung aus `J4`):**
  - Expliziter Auslöser (*„Maßnahmen ermitteln“*) sowie jederzeit freier Dialog mit *BeetGeflüster* (Online-Funktion).
  - Kontextbezogene Auswertung auf Basis von Bestand (inkl. Schicht-Attribut), Chronologie, Standortfaktoren, aktuellem/kommendem Wetter am Geo-Standort sowie Gartenzielen.
  - Priorisierte Empfehlungen mit verständlicher edukativer „Warum“-Erklärung und selektiver Übernahme in die To-Do-Liste.
  - Dialogische Beratung zu Saisonplanung, Folgekulturen, Mischkultur und Neupflanzungen auf Basis von Bestand & Chronologie (ohne eigene Karten-Planungsebene).
- **To-Dos & Chronologie (`J3`):**
  - To-Do-Liste für übernommene Vorschläge und eigene manuelle Aufgaben mit Element-/Bereichs-Verknüpfung (vollständig offline nutzbar).
  - Abhaken erzeugt automatisch einen datierten Chronologie-Eintrag (optional mit Notiz, Abweichung oder Foto); zusätzlich jederzeit spontane Dokumentation von Beobachtungen, Fotos, Ernten und Maßnahmen.
  - Strukturierte Chronologie-Ansicht (Liste/Verlauf) pro Element und für den gesamten Garten.
- **Foto-Erkennung & Akuthilfe (`J5`):**
  - Foto-Upload (ein oder mehrere Fotos) und Beschreibung zur Pflanzenerkennung sowie zur Einordnung von Symptomen, Schäden und Schädlingen (Online-Analyse; Fotos am Element selbst können auch offline abgelegt werden).
  - Dialogische Rückmeldung mit transparenter Unsicherheit, Verwechslungshinweisen (z. B. giftige Pflanzen) und gezielten Rückfragen.
  - 1-Klick-Übernahme bzw. Verfeinerung erkannter Pflanzen im Bestand sowie Speicherung von Foto & Befund in der Element-Chronologie.
  - Naturnahe Handlungsoptionen mit „Warum“-Erklärung, klarem Hinweis (keine rechtsverbindliche Pflanzenschutz-Freigabe) und selektiver Übernahme in die To-Do-Liste.

### Bewusst nach dem MVP (Backlog)

- **Umschaltbarer Karten-Planungsmodus (`J4`):** Visuelle Planungsebene getrennt vom Ist-Bestand mit Status *„Geplant“*, Ziel-Zeitraum (z. B. *Frühjahr 2027*), prüfender Planung auf der Karte und nahtloser Übernahme in den aktiven Bestand *(Ausbaustufe 1)*.
- **Visuelle Z-Ebenen-Steuerung auf der Karte (`DEC-006`):** Interaktive Ebenen-Filter und 2,5D-Darstellung vertikaler Überlagerungen direkt in der Kartenansicht.
- **Zeit-Animation / Zeitraffer-Ansicht (`J3`):** Visuelles Abspielen der historischen (und später geplanten) Gartenentwicklung direkt auf der Gartenkarte.
- **Mehrpersonen-Kollaboration am selben Garten (`DEC-004`):** Einladung und Rechteverwaltung für *Mit-Gärtner (Editor)* und *Helfer / Gast (Read-Only + Fragen)*.
- **Erweiterter Komfort & Proaktivität:** Automatisch vorgeschlagene Nachbeobachtungs-To-Dos bei Symptomen (`J5`, z. B. *„In 5 Tagen erneut prüfen“*) sowie optionale proaktive Erinnerungen/Benachrichtigungen (im MVP bleibt die Maßnahmenermittlung rein explizit ausgelöst).

*(Dauerhaft Out of Scope bleiben die in [00-overview.md](./00-overview.md) Abschnitt 5 festgelegten Nicht-Ziele wie Vereinsverwaltung, Social Network, Shop, Voll-CAD, IoT-Steuerung und rechtsverbindliche Pflanzenschutz-Freigaben.)*

## 4. Randfälle & Grenzen

### Local-First-Betrieb & Offline-Nutzung (`DEC-008`)
- **Volle Offline-Nutzbarkeit der Kerndaten:** Alle statischen und historischen Daten des eigenen Gartens (Inventarisierung, Anlegen/Ändern von Elementen auf der Karte, Beobachtungen, Fotos am Element, To-Dos, Chronologie) werden primär lokal auf dem Endgerät gespeichert und müssen ohne Internetempfang uneingeschränkt funktionieren.
- **Explizite Cloud-Synchronisation:** Sobald Internet verfügbar ist, kann der Nutzer seinen aktuellen lokalen Stand bewusst mit der Cloud synchronisieren. *(Technische Ausarbeitung zu Sync-Konflikten und Offline-Kartenkacheln folgt in Modul `04`, siehe `Q-002`.)*
- **Klare Abgrenzung von Online-Funktionen:** Internetabhängige Zusatzfunktionen (LLM-Dialog, Maßnahmenermittlung, Foto-Erkennung, Wetterdaten, externe Pflanzendatenbanken) werden ohne Verbindung klar als Online-Funktion gekennzeichnet; lokal erfasste Inhalte und Fotos können später bei bestehendem Netz ausgewertet werden.

### Ausfall oder Nichtverfügbarkeit externer Dienste (Graceful Degradation)
- **Wetter-API nicht erreichbar:** Maßnahmenermittlung (`J2`) und Akuthilfe (`J5`) funktionieren weiterhin und stützen sich auf Jahreszeit, Geo-Standort, Bestand und Historie – mit transparentem Hinweis *„ohne aktuelle Wetterdaten“*.
- **KI-/LLM-Dienst nicht erreichbar oder fehlerhaft:** Alle lokalen Kernfunktionen (Karte, Bestand, To-Dos, Beobachtungen, Fotos, Chronologie) bleiben uneingeschränkt nutzbar. Der Nutzer erhält eine klare Fehlermeldung, ohne dass bereits eingegebene Texte oder ausgewählte Fotos verloren gehen.

### Lebensende von Pflanzen & Bereichen (Historie bewahren vs. Löschen)
- **Standardfall – „Entfernt / Beendet“:** Stirbt eine Pflanze ab, wird ein Gehölz gerodet oder ist eine einjährige Gemüsekultur abgeerntet, wird das Element als **entfernt/beendet** markiert (mit Enddatum). Es verschwindet aus dem aktiven Ist-Bestand, bleibt aber inklusive Zeitraum in der Chronologie erhalten, damit Fruchtfolge- und Verlaufsanalysen über Jahre hinweg intakt bleiben.
- **Ausnahmefall – Echtes Löschen:** Für versehentlich oder doppelt angelegte Einträge steht eine echte Löschfunktion mit expliziter Bestätigung zur Verfügung.

### Unvollständiger Kontext, Mehrdeutigkeit & Zielkonflikte
- **Fast leerer Garten / fehlende Standortfaktoren:** *BeetGeflüster* blockiert `J2` nicht, sondern gibt allgemeine saisonale Orientierung auf Basis von Standort/Ziel und fragt fehlende Angaben gezielt und niedrigschwellig nach.
- **Widersprüchliche Gartenziele:** Stehen Ziele im Spannungsfeld (z. B. maximaler Ertrag vs. minimaler Pflegeaufwand), benennt *BeetGeflüster* den Zielkonflikt transparent und zeigt verständliche Abwägungsoptionen auf.
- **Unscharfe oder mehrdeutige Fotos (`J5`):** Statt Scheinsicherheit zu erzeugen, weist *BeetGeflüster* Unsicherheiten klar aus, stellt 1–2 gezielte Rückfragen (z. B. Blattunterseite, Wuchshöhe, Geruch) oder bittet um ein schärferes Detailfoto.

### Sicherheits- & Rechtsgrenzen
- **Giftpflanzen & Essbarkeit:** Keine Verzehr-Freigabe; bei möglicher Verwechslungsgefahr mit giftigen Arten erfolgt ein deutlicher, prominenter Warnhinweis.
- **Pflanzenschutz:** Keine rechtsverbindliche Freigabe oder Anwendungsempfehlung für chemische Pflanzenschutzmittel; Fokus liegt auf naturnaher Orientierung und verständlicher Aufklärung (`00-overview.md`).
- **Rechtliche Rahmenbedingungen (z. B. Vogelschutz-/Schnittzeiten):** *BeetGeflüster* weist edukativ und unverbindlich auf typische regionale Schutzzeiten (z. B. starker Heckenschnitt im Frühjahr/Sommer) hin, ausdrücklich ohne Rechtsberatung.

## 5. Offene Punkte

Siehe [open-questions.md](./open-questions.md).
