# 01 – Rollen, User-Journeys & MVP-Scope

- **Status:** Abgestimmt
- **Letzte Aktualisierung:** 2027-01-02
- **Verwandte Entscheidungen:** `DEC-003`, `DEC-004`, `DEC-005`, `DEC-006`, `DEC-007`, `DEC-008`, `DEC-009`, `DEC-010`, `DEC-011`

## 1. Benutzerrollen & Personas

### Benutzerrollen (`DEC-004`, `DEC-009`)

| Rolle | Phase | Verantwortlichkeiten & Rechte |
| :--- | :--- | :--- |
| **Gartenbesitzer (Owner)** | **MVP** *(mehrere Owner pro Garten nach MVP / im Datenmodell mitgedacht)* | Legt einen oder mehrere eigene Gärten an (Standardstart lokal ohne Registrierung), kartiert Fläche & Elemente (2D + Z-Ebenen), pflegt Bestand, Aktivitäten & Verlauf (Gartenereignisse), verwaltet Ziele/Standortfaktoren und führt Dialoge mit dem Garten. |
| **Helfer / Gast (Read-Only + Fragen)** | **Nach MVP** *(im Datenmodell mitgedacht)* | Sieht Gartenkarte, Bestand, Verlauf (Gartenereignisse) und anstehende Aktivitäten ein und kann Rückfragen stellen, ohne Bestandsdaten zu verändern (z. B. Urlaubsvertretung, Gießhilfe). |

*(Die ursprünglich erwogene Zwischenrolle „Editor“ entfällt zugunsten mehrerer gleichberechtigter Owner, siehe `DEC-009`. Technischer Systembetrieb / Administration ist keine fachliche Nutzungsrolle.)*

### Kern-Personas

#### Persona 1: Lena – die Garten-Einsteigerin
- **Kontext:** Hat frisch einen Kleingarten oder kleinen Hausgarten übernommen; kennt viele bereits vorhandene Pflanzen und Gehölze noch nicht sicher.
- **Ziele:** Möchte ihren Garten Schritt für Schritt naturnah und pflegeleicht entwickeln, grobe Pflegefehler vermeiden und verstehen, *warum* welche Aktivität sinnvoll ist.
- **Schmerzpunkte:** Überforderung durch Fachbegriffe und widersprüchliche Ratgeber; verliert schnell die Lust, wenn die Ersterfassung zu kompliziert ist.
- **Typische Fragen an BeetGeflüster:** *„Was wächst hier eigentlich und wie erfasse ich es schnell?“*, *„Was sind meine 3 wichtigsten Aktivitäten diesen Monat für einen insektenfreundlichen Garten – und warum?“*

#### Persona 2: Markus – der ambitionierte Hobbygärtner
- **Kontext:** Bewirtschaftet seit Jahren einen vielfältigen Garten mit Obstbäumen, Beerensträuchern, Gemüse-/Hochbeeten, Stauden und mehrschichtigen Bereichen (z. B. Bodendecker unter Bäumen).
- **Ziele:** Möchte den Überblick über artspezifische Schnittzeiten, wiederkehrende saisonale Aktivitäten, Folgekulturen, Mischkultur/Verträglichkeiten und Krankheitsverläufe über mehrere Saisons hinweg behalten und sein Wissen gezielt vertiefen.
- **Schmerzpunkte:** Trotz Erfahrung fehlen Detailwissen und lückenlose Erinnerung über Jahre; allgemeine KI-Chats kennen den eigenen Bestand, Boden, Witterung und Historie nicht.
- **Typische Fragen an BeetGeflüster:** *„Was hat heute höchste Priorität gegeben meinem Ziel und dem aktuellen Wetter?“*, *„Warum schneide ich meinen Apfelbaum im Sommer statt im Frühjahr?“*, *„Welche Folgekultur passt nächstes Jahr in Hochbeet 2?“*

## 2. Kern-User-Journeys

### Überblick

| ID | Kern-Journey | Primäre Personas | Zweck |
| :--- | :--- | :--- | :--- |
| **J1** | Garten anlegen & inventarisieren | Lena, Markus | Digitalen Garten-Zwilling niedrigschwellig aufbauen und schrittweise verfeinern |
| **J2** | Aktivitäten ermitteln & Dialog | Lena, Markus | Explizit priorisierte Aktivitätsvorschläge mit Wissensbeitrag abrufen und im Dialog vertiefen |
| **J3** | Aktivitäten erledigen, Pflege & Verlauf dokumentieren | Lena, Markus | Offene (einmalige & wiederkehrende) Aktivitäten abarbeiten sowie Beobachtungen, Ernten und Gartenereignisse im Verlauf festhalten |
| **J4** | Saison- & Entwicklungsplanung | Markus, Lena | Folgekulturen, Mischkultur, Neupflanzungen und mittel-/langfristige Entwicklung planen |
| **J5** | Erkennen & Akuthilfe | Lena, Markus | Unbekannte Pflanzen bestimmen oder Symptome/Krankheiten einordnen und direkt im Bestand bzw. Verlauf sichern |

### J1 – Garten anlegen & inventarisieren *(niedrigschwellig, hybrid & agentenfähig)*
- **Auslöser:** Ein Gartenbesitzer (Owner) startet neu mit *BeetGeflüster* (standardmäßig lokal ohne Registrierung) oder ergänzt seinen bestehenden Garten um weitere Bereiche/Elemente.
- **Ablauf:**
  1. **Minimaler Pflicht-Start:** Nutzer legt einen Garten (eine zusammenhängende Fläche) mit Namen sowie persönlichen Gartenzielen (vordefinierte Kategorien + optionaler Freitext, 1 priorisiertes Hauptziel) an – klassisch über die UI **oder** frei im Dialog bzw. per Spracheingabe über den Agenten (`DEC-010`). Der **Geo-Bezug** (Standort bzw. 2D-Umriss auf der Karte nach `DEC-006`) ist zu Beginn **optional** und aktiviert Karten- und Wetterbezug, sobald er hinterlegt wird.
  2. **Optionale Standortfaktoren:** Angaben wie Bodenbeschaffenheit (z. B. lehmig, sandig), Sonnen-/Schattenlage, Wasserverfügbarkeit oder Wind/Mikroklima können direkt beim Setup oder später – auch nebenbei per Dialog/Spracheingabe ohne starres Formulargerüst – auf Garten-, Bereichs- oder Element-Ebene ergänzt werden.
  3. **Hybride Inventarisierung:** Nutzer kann flache Bereiche und Gartenelemente (Einzelpflanzen, Pflanzengruppen oder Strukturen) flexibel erfassen – entweder direkt als einfache 2D-Formen (Kreis, Oval, Rechteck, Freiform) inkl. optionaler Schicht (Z-Ebene) auf der Gartenkarte **oder** schnell per Liste, Foto, Text-Dialog oder **Spracheingabe** (der Agent legt Einträge per Tool-Call direkt an und zeigt eine transparente Änderungs-Zusammenfassung, `DEC-010`).
  4. **Schrittweise Verfeinerung:** Unverortete oder grob angelegte Einträge lassen sich jederzeit auf der Karte platzieren und um Details (Sorte, historische Pflanz-/Verlaufsdaten, Z-Schicht, individuelle Ziele/Standortfaktoren, Fotos, Notizen) anreichern.
- **Ergebnis:** Ein sofort nutzbarer digitaler Garten-Zwilling ohne hohe Einstiegshürde, der über die Zeit immer präziser wird.

### J2 – Aktivitäten ermitteln & Dialog *(„Was steht als Nächstes an?“)*
- **Auslöser:** Der Nutzer möchte wissen, welche Pflege- oder Entwicklungsaktivitäten aktuell am sinnvollsten sind, hat eine konkrete situative Frage oder möchte per Text/Spracheingabe direkt Änderungen im Garten-Zwilling vornehmen.
- **Ablauf:**
  1. **Expliziter Auslöser:** Der Nutzer klickt gezielt auf eine Aktion zur Aktivitätenermittlung (z. B. *„Aktivitäten ermitteln“*) – alternativ führt er jederzeit seinen fortlaufenden Garten-Dialog per Text oder **Spracheingabe** mit *BeetGeflüster* *(Online-Funktion; bereits geführte Dialoge bleiben offline nachlesbar)*.
  2. **Kontextbezogene Auswertung:** *BeetGeflüster* berücksichtigt den aktuellen Bestand (inkl. Z-Schichten), den bisherigen Verlauf (Gartenereignisse), Standortfaktoren (3-stufig vererbt), aktuelles/kommendes Wetter (sofern Geo-Bezug und Internet vorhanden) sowie die hinterlegten Garten-, Bereichs- und Elementziele.
  3. **Priorisierte Aktivitätsvorschläge mit Wissensbeiträgen:** Vorgeschlagene Aktivitäten werden nach Dringlichkeit/Nutzen priorisiert und verknüpfen stets verständliche **individuelle** und/oder **kuratierte Wissensbeiträge** zu den biologischen und ökologischen Zusammenhängen (z. B. *warum* jetzt schneiden, mulchen oder noch abwarten).
  4. **Vertiefender Dialog & direkte Agenten-Aktionen:** Der Nutzer kann zu einzelnen Vorschlägen oder allgemeinen Gartenfragen nachhaken und dabei z. B. fehlende Standortinfos, neue Elemente oder Anpassungen direkt im Gespräch per Tool-Call anlegen bzw. aktualisieren lassen (`DEC-010`).
  5. **Übernehmen oder Verwerfen:** Relevante Vorschläge übernimmt der Nutzer bewusst als **offene Aktivität** (einmalig oder wiederkehrend mit Zeitfenster, bezogen auf 0..n Bereiche/Gartenelemente oder den gesamten Garten); unerwünschte Vorschläge markiert er als **verworfen**, damit sie nicht sofort wiederkehren.
- **Ergebnis:** Konkrete, verstandene nächste Aktivitäten in der eigenen Aktivitätenliste – als direkte Brücke in **J3** (Erledigung und Fortschreibung des Verlaufs).

### J3 – Aktivitäten erledigen, Pflege & Verlauf dokumentieren
- **Auslöser:** Der Nutzer setzt eine übernommene oder selbst angelegte Aktivität um, macht eine Beobachtung im Garten (z. B. Austrieb, Blüte, Schädlingsbefall), erntet oder möchte die Entwicklung seines Gartens über die Zeit nachvollziehen bzw. historische Fakten nachtragen.
- **Ablauf:**
  1. **Weg 1 – Offene Aktivität abschließen:** Der Nutzer erledigt eine einmalige oder wiederkehrende Aktivität aus seiner Aktivitätenliste (aus **J2**, **J4** oder selbst angelegt, z. B. Mulchen, Kleberinge anbringen, Weißkalk streichen, Gehölzschnitt mit flexiblem Zeitfenster) – per Klick in der UI oder direkt im Dialog/per Spracheingabe. Die erledigte Aktivität wird automatisch datiert als **Gartenereignis** im Verlauf hinterlegt und lässt sich optional um eine Notiz, Abweichung oder ein Foto ergänzen.
  2. **Weg 2 – Spontan & historisch dokumentieren:** Unabhängig von offenen Aktivitäten kann der Nutzer jederzeit (auch offline per UI, oder online per Dialog/Spracheingabe über den Agenten) **Gartenereignisse** in den **3 Kategorien** (*Erledigte Aktivität*, *Beobachtung*, *Ernte*) erfassen – inklusive **rückwirkender oder grober historischer Angaben** (z. B. *„Herbst 2024“*) – sowie eigene einmalige oder wiederkehrende Aktivitäten anlegen.
  3. **Verlauf & Zeit-Animation erleben:** Pro Element, Bereich und für den gesamten Garten entsteht eine lückenlose Historie über Monate, Saisons und Jahre. Über eine **Zeit-Animation / Zeitraffer-Ansicht** lässt sich die Veränderung des Gartens im Verlauf (optional bis in geplante Zeiträume aus **J4**) visuell abspielen *(Einordnung MVP vs. Backlog in Abschnitt 3)*.
- **Ergebnis:** Der digitale Garten-Zwilling bleibt im Alltag mühelos aktuell und liefert die unverzichtbare historische Datengrundlage für zukünftige Vorschläge in **J2** und Planungen in **J4**.

### J4 – Saison- & Entwicklungsplanung *(mit Planungsmodus)*
- **Auslöser:** Der Nutzer plant Veränderungen für kommende Saisons – etwa Folgekulturen/Fruchtfolge auf Beeten, Neupflanzungen, Mischkultur oder die schrittweise Umgestaltung Richtung Gartenziel (z. B. naturnäher/insektenfreundlicher).
- **Ablauf:**
  1. **Planungsmodus aktivieren:** Der Nutzer schaltet bewusst in den **Planungsmodus**, sodass geplante Änderungen klar vom aktuellen Ist-Bestand getrennt bleiben.
  2. **Änderungen skizzieren & vormerken:** Auf der Gartenkarte bzw. am Beet legt der Nutzer geplante Folgekulturen, neue Pflanzen oder umgestaltete Bereiche (2D + optionale Z-Ebene) mit einem Ziel-Zeitraum (z. B. *Frühjahr 2027*) und dem Status **„Geplant“** an.
  3. **Dialogische Prüfung & Wissensberatung:** Im Dialog prüft *BeetGeflüster* die Planung gegen Bestand, bisherigen Verlauf (z. B. Vorjahreskultur), Standortfaktoren und Ziele – warnt bei ungünstiger Fruchtfolge oder Unverträglichkeiten, schlägt Alternativen vor und erklärt die biologischen Zusammenhänge.
  4. **Übergang in Umsetzung & Bestand:** Aus der Planung können vorbereitende offene Aktivitäten für **J3** entstehen (z. B. Saatgut besorgen, Beet vorbereiten). Bei tatsächlicher Umsetzung wird ein geplantes Element nahtlos in den aktiven Ist-Bestand und den zeitlichen Verlauf überführt.
- **Ergebnis:** Durchdachte, nachvollziehbare Saison- und Entwicklungspläne, die ohne Verfälschung des Ist-Bestands getestet und später sauber in die Realität übernommen werden.

### J5 – Erkennen & Akuthilfe
- **Auslöser:** Der Nutzer steht vor einer unbekannten Pflanze (*„Was wächst hier eigentlich?“*) oder bemerkt akute Symptome, Schäden bzw. Schädlinge (*„Was hat meine Pflanze?“*).
- **Ablauf:**
  1. **Foto & Beschreibung erfassen:** Der Nutzer lädt ein oder mehrere Fotos hoch und/oder beschreibt das Merkmal bzw. Problem (per Text oder Spracheingabe) – entweder frei oder direkt am betroffenen Gartenelement.
  2. **Dialogische Einordnung mit transparenter Unsicherheit:** Unter Einbezug von Gartenkontext, Standortfaktoren und Verlauf nennt *BeetGeflüster* die wahrscheinlichsten Arten bzw. Ursachen, weist ehrlich auf Unsicherheiten und mögliche Verwechslungsgefahren (z. B. giftige Pflanzen) hin und stellt bei Bedarf 1–2 gezielte Rückfragen (z. B. Blattunterseite, Geruch, Verlauf).
  3. **Rückfluss bei Pflanzenerkennung:** Die bestimmte Pflanze lässt sich mit einem Klick als neuer Bestandseintrag anlegen oder verfeinert einen zuvor grob erfassten Eintrag (z. B. *„unbekannter Strauch“*) – inklusive optionaler Verortung auf der Gartenkarte.
  4. **Rückfluss bei Symptomen & Akuthilfe:** Foto und Befund werden als **Beobachtung** (Gartenereignis) direkt im **Element-Verlauf** gespeichert. Vorgeschlagene naturnahe Aktivitäten enthalten verständliche Wissensbeiträge sowie den klaren Hinweis, dass es sich nicht um eine rechtsverbindliche Pflanzenschutz-Freigabe handelt, und können selektiv als **offene Aktivitäten** übernommen werden. *(Automatisch vorgeschlagene Nachbeobachtungs-Aktivitäten wie „In 5 Tagen erneut prüfen“ sind als spätere Ausbaustufe nach dem MVP vorgemerkt.)*
- **Ergebnis:** Einsteiger wie *Lena* bauen ihren Garten-Zwilling ohne Fachwissen sicher aus; akute Probleme werden naturnah, nachvollziehbar und lückenlos im Verlauf dokumentiert.

## 3. MVP-Scope vs. Spätere Ausbaustufen (`DEC-007`, `DEC-009`, `DEC-010`, `DEC-011`)

### Im MVP enthalten

- **Local-First & expliziter Cloud-Sync (`DEC-008`, `DEC-009`):** Standardstart erfolgt **lokal ohne Registrierung** auf dem Endgerät; alle eigenen Garten-, Karten-, Foto-, Aktivitäten-, Ereignis-/Verlaufs- und bisherigen Dialogdaten sind vollständig offline nutzbar. Nach optionaler Konto-Anmeldung gleicht ein **ausschließlich explizit ausgelöster** Cloud-Sync **sämtliche Gärten des Kontos inklusive Fotos** ab. Externe API-Dienste (LLM, Wetter, Pflanzendatenbanken) schalten bei Online-Verbindung Zusatzfunktionen frei.
- **API-First, Agenten-Tool-Calling & Spracheingabe (`DEC-010`):** Sämtliche fachlichen App-Funktionen stehen API-First über eine einheitliche Schnittstelle für UI **und** LLM-Tool-Calling zur Verfügung. Nutzer können im Garten-Dialog per Text oder **Spracheingabe (Voice-to-Text)** auch direkt Änderungen vornehmen (z. B. Garten/Standortfaktoren anlegen, Pflanzen, Beobachtungen oder Aktivitäten erfassen). Normales Anlegen/Ergänzen erfolgt direkt mit transparenter Änderungs-Zusammenfassung und Korrektur-/Rückgängig-Option; destruktive Aktionen erfordern immer eine explizite Bestätigung.
- **Multi-User & Owner-Rolle (`DEC-004`, `DEC-009`):** Verwaltung eines oder mehrerer eigener Gärten in der Rolle *Gartenbesitzer (Owner)*. (Datenmodell und Architektur werden für mehrere gleichberechtigte Owner und die Rolle *Gast / Helfer* vorbereitet.)
- **Hybride Garten-Inventarisierung (`J1`):**
  - Minimaler Pflicht-Start (Gartenname für eine zusammenhängende Fläche, Gartenziele mit 1 priorisiertem Hauptziel; **Geo-Bezug zu Beginn optional**, aktiviert Karte & Wetter nach Hinterlegung).
  - 3-stufig vererbbare Ziele und Standortfaktoren inkl. Bodenbeschaffenheit (Garten als Default → Bereich → Gartenelement).
  - Flache Bereiche (ohne Verschachtelung, 2D-Form optional) und Gartenelemente (Einzelobjekt oder Gruppe/Struktur, zugeordnet zu 0 oder 1 Bereich), flexibel per 2D-Karte, schneller Liste/Foto oder frei im Dialog/per Spracheingabe erfass- und verfeinerbar.
  - **Z-Ebenen (MVP-Schnitt):** Einfaches, optionales Schicht-Attribut (6 feste Schichten inkl. *Wurzel-/Zwiebelschicht*, getrennt von Bodenbeschaffenheit) an Gartenelement oder Bereich.
- **Aktivitäten ermitteln, Garten-Dialog & Wissensbasis (`J2`, Basis-Beratung aus `J4`, `DEC-009`, `DEC-011`):**
  - Expliziter Auslöser (*„Aktivitäten ermitteln“*) sowie **ein fortlaufender Garten-Dialog pro Garten** (Online-Funktion für neue KI-Antworten; bisherige Dialoge offline nachlesbar).
  - Kontextbezogene Auswertung auf Basis von Bestand (inkl. Z-Schichten), Verlauf (Gartenereignissen), Standortfaktoren, Wetter am Geo-Standort (falls vorhanden) sowie Zielen.
  - **Zweistufiges Gartenwissen (Wissensbeiträge):** Kuratierte, globale **Offline-Wissensbasis** zu Grundlagen (z. B. Wachstumsgesetze, Mulchen, Kompost/Heißrotte, Obstbaumschnitt – im MVP direkt durchstöberbar) plus **individuelle** Wissensbeiträge aus Dialogen; beide kombinierbar an Aktivitäten verlinkbar.
  - Vorgeschlagene Aktivitäten selektiv als *Offen* übernehmen oder als *Verworfen* markieren; dialogische Beratung zu Saisonplanung/Folgekulturen (ohne eigene Karten-Planungsebene).
- **Aktivitäten & Verlauf / Gartenereignisse (`J3`, `DEC-009`, `DEC-011`):**
  - Aktivitätenliste für übernommene und manuell angelegte **einmalige sowie wiederkehrende Aktivitäten** (z. B. jährlich für Mulchen, Weißkalk, Kleberinge, Gehölzschnitt) mit Datum oder **flexiblem Zeitfenster** (vollständig offline nutzbar).
  - Abschließen erzeugt automatisch ein **Gartenereignis**; zusätzlich spontane und **rückwirkende/grobe historische Dokumentation** von Gartenereignissen in genau **3 Kategorien** (*Erledigte Aktivität*, *Beobachtung*, *Ernte*) inkl. Fotos und Notizen.
  - Strukturierte Verlaufsansicht (Chronologie / Liste) pro Element, Bereich und für den gesamten Garten.
- **Foto-Erkennung & Akuthilfe (`J5`):**
  - Foto-Upload (ein oder mehrere Fotos) und Beschreibung zur Pflanzenerkennung sowie zur Einordnung von Symptomen, Schäden und Schädlingen (Online-Analyse; Fotos am Element selbst können auch offline abgelegt werden).
  - Dialogische Rückmeldung mit transparenter Unsicherheit, Verwechslungshinweisen (z. B. giftige Pflanzen) und gezielten Rückfragen.
  - 1-Klick-Übernahme bzw. Verfeinerung erkannter Pflanzen im Bestand sowie Speicherung von Foto & Befund als *Beobachtung* (Gartenereignis) im Element-Verlauf.
  - Naturnahe Aktivitätsvorschläge mit Wissensbeitrag, klarem Hinweis (keine rechtsverbindliche Pflanzenschutz-Freigabe) und selektiver Übernahme als offene Aktivitäten.

### Bewusst nach dem MVP (Backlog)

- **Sprachausgabe (Voice Output / Vorlesen) (`DEC-010`):** Akustisches Vorlesen von Antworten und Erklärungen als Ergänzung zur MVP-Spracheingabe.
- **Mehrere thematische Dialog-Threads pro Garten (`DEC-009`):** Aufteilung des Garten-Dialogs in separate thematische bzw. elementbezogene Threads *(nächste Ausbaustufe)*.
- **Umschaltbarer Karten-Planungsmodus (`J4`):** Visuelle Planungsebene getrennt vom Ist-Bestand mit Status *„Geplant“*, Ziel-Zeitraum (z. B. *Frühjahr 2027*), prüfender Planung auf der Karte und nahtloser Übernahme in den aktiven Bestand *(Ausbaustufe 1)*.
- **Visuelle Z-Ebenen-Steuerung auf der Karte (`DEC-006`):** Interaktive Ebenen-Filter und 2,5D-Darstellung vertikaler Überlagerungen direkt in der Kartenansicht.
- **Zeit-Animation / Zeitraffer-Ansicht (`J3`):** Visuelles Abspielen der historischen (und später geplanten) Gartenentwicklung direkt auf der Gartenkarte.
- **Mehrpersonen-Kollaboration am selben Garten (`DEC-004`, `DEC-009`):** Einladung und Rechteverwaltung für weitere gleichberechtigte *Owner* sowie *Helfer / Gast (Read-Only + Fragen)*.
- **Erweiterter Komfort & Proaktivität:** Automatisch vorgeschlagene Nachbeobachtungs-Aktivitäten bei Symptomen (`J5`, z. B. *„In 5 Tagen erneut prüfen“*) sowie optionale proaktive Erinnerungen/Benachrichtigungen (im MVP bleibt die Aktivitätenermittlung rein explizit ausgelöst).

*(Dauerhaft Out of Scope bleiben die in [00-overview.md](./00-overview.md) Abschnitt 5 festgelegten Nicht-Ziele wie Vereinsverwaltung, Social Network, Shop, Voll-CAD, IoT-Steuerung und rechtsverbindliche Pflanzenschutz-Freigaben.)*

## 4. Randfälle & Grenzen

### Local-First-Betrieb & Offline-Nutzung (`DEC-008`, `DEC-009`, `DEC-011`)
- **Volle Offline-Nutzbarkeit der Kerndaten:** Alle statischen und historischen Daten des eigenen Gartens (Inventarisierung, Anlegen/Ändern von Elementen auf der Karte, Aktivitäten, Beobachtungen, Ernten, Fotos, Verlauf/Gartenereignisse, bisherige Dialoge sowie die kuratierte Wissensbasis) sind primär lokal auf dem Endgerät verfügbar und funktionieren ohne Internetempfang (Standardstart lokal ohne Registrierung).
- **Explizite Cloud-Synchronisation:** Sobald ein Konto verbunden und Internet verfügbar ist, löst der Nutzer den Abgleich **immer explizit** aus; synchronisiert werden sämtliche Gärten des Kontos inklusive Fotos. *(Technische Ausarbeitung zu Sync-Konflikten und Offline-Kartenkacheln folgt in Modul `04`, siehe `Q-002`.)*
- **Klare Abgrenzung von Online-Funktionen:** Internetabhängige Zusatzfunktionen (neue KI-Dialogantworten inkl. Agenten-Tool-Calls, Aktivitätenermittlung, Foto-Erkennung, Wetterdaten, externe Pflanzendatenbanken) werden ohne Verbindung klar als Online-Funktion gekennzeichnet; lokal erfasste Inhalte und Fotos können später bei bestehendem Netz ausgewertet werden.

### Fehlinterpretationen bei Agenten-Aktionen & Spracheingabe (`DEC-010`)
- **Transparenz & einfaches Korrigieren:** Jede per Dialog oder Spracheingabe ausgeführte Schreib-Aktion (z. B. neu angelegte Pflanze, geänderter Standortfaktor, erfasste Beobachtung) wird dem Nutzer sofort als klare Änderungs-Zusammenfassung angezeigt und lässt sich mit einem Schritt korrigieren oder rückgängig machen.
- **Schutz vor versehentlichem Verlust:** Destruktive Tool-Calls (z. B. Element/Bereich *Entfernen/Beenden* oder *echtes Löschen*) werden niemals still ausgeführt, sondern erfordern immer eine explizite Bestätigung durch den Nutzer.
- **Missverständliche Spracheingabe:** Bei unklarer Transkription oder mehrdeutigen Bezügen (z. B. zwei ähnliche Beete) fragt der Agent gezielt kurz nach, statt still den falschen Eintrag zu ändern.

### Ausfall oder Nichtverfügbarkeit externer Dienste (Graceful Degradation)
- **Wetter-API nicht erreichbar (oder kein Geo-Bezug hinterlegt):** Aktivitätenermittlung (`J2`) und Akuthilfe (`J5`) funktionieren weiterhin und stützen sich auf Jahreszeit, Bestand, Standortfaktoren und Historie – mit transparentem Hinweis *„ohne aktuelle Wetterdaten“*.
- **KI-/LLM-Dienst nicht erreichbar oder fehlerhaft:** Alle lokalen Kernfunktionen (Karte, Bestand, Aktivitäten, Beobachtungen, Ernten, Fotos, Verlauf/Gartenereignisse, bisherige Dialoge, kuratierte Wissensbasis) bleiben uneingeschränkt nutzbar. Der Nutzer erhält eine klare Fehlermeldung, ohne dass bereits eingegebene Texte oder ausgewählte Fotos verloren gehen.

### Lebensende von Pflanzen & Bereichen (Historie bewahren vs. Löschen)
- **Standardfall – „Entfernt / Beendet“:** Stirbt eine Pflanze ab, wird ein Gehölz gerodet, ist eine einjährige Gemüsekultur abgeerntet oder wird ein Bereich zurückgebaut, wird das Element bzw. der Bereich als **entfernt/beendet** markiert (mit Enddatum). Es verschwindet aus dem aktiven Ist-Bestand, bleibt aber inklusive Zeitraum im Verlauf erhalten, damit Fruchtfolge- und Verlaufsanalysen über Jahre hinweg intakt bleiben.
- **Ausnahmefall – Echtes Löschen:** Für versehentlich oder doppelt angelegte Einträge steht eine echte Löschfunktion mit expliziter Bestätigung zur Verfügung.

### Unvollständiger Kontext, Mehrdeutigkeit & Zielkonflikte
- **Fast leerer Garten / fehlende Standortfaktoren:** *BeetGeflüster* blockiert `J2` nicht, sondern gibt allgemeine saisonale Orientierung auf Basis von Ziel/Jahreszeit und fragt fehlende Angaben gezielt und niedrigschwellig nach.
- **Widersprüchliche Ziele:** Stehen Ziele im Spannungsfeld (z. B. maximaler Ertrag vs. minimaler Pflegeaufwand), berücksichtigt *BeetGeflüster* das priorisierte Hauptziel bzw. bereichs-/elementspezifische Ziele, benennt Zielkonflikte transparent und zeigt verständliche Abwägungsoptionen auf.
- **Unscharfe oder mehrdeutige Fotos (`J5`):** Statt Scheinsicherheit zu erzeugen, weist *BeetGeflüster* Unsicherheiten klar aus, stellt 1–2 gezielte Rückfragen (z. B. Blattunterseite, Wuchshöhe, Geruch) oder bittet um ein schärferes Detailfoto.

### Sicherheits- & Rechtsgrenzen
- **Giftpflanzen & Essbarkeit:** Keine Verzehr-Freigabe; bei möglicher Verwechslungsgefahr mit giftigen Arten erfolgt ein deutlicher, prominenter Warnhinweis.
- **Pflanzenschutz:** Keine rechtsverbindliche Freigabe oder Anwendungsempfehlung für chemische Pflanzenschutzmittel; Fokus liegt auf naturnaher Orientierung und verständlicher Aufklärung (`00-overview.md`).
- **Rechtliche Rahmenbedingungen (z. B. Vogelschutz-/Schnittzeiten):** *BeetGeflüster* weist edukativ und unverbindlich auf typische regionale Schutzzeiten (z. B. starker Heckenschnitt im Frühjahr/Sommer) hin, ausdrücklich ohne Rechtsberatung.

## 5. Offene Punkte

Siehe [open-questions.md](./open-questions.md).
