# 02 – Fachmodell, Glossar & Daten

- **Status:** Abgestimmt
- **Letzte Aktualisierung:** 2027-01-02
- **Verwandte Entscheidungen:** `DEC-004`, `DEC-006`, `DEC-007`, `DEC-008`, `DEC-009`, `DEC-010`, `DEC-011`

## 1. Fachglossar

| Begriff | Bedeutung im Kontext von BeetGeflüster |
| :--- | :--- |
| **Garten** | Oberstes digitales Abbild genau **einer zusammenhängenden bewirtschafteten Fläche** (z. B. Kleingartenparzelle oder Hausgarten; räumlich getrennte Grundstücke werden jeweils als eigener Garten angelegt). Ein Nutzer kann mehrere Gärten verwalten. Der Geo-Bezug (Geo-Punkt oder 2D-Umriss nach `DEC-006`) ist zu Beginn **optional** und aktiviert Karten- und Wetterbezug, sobald er hinterlegt wird. |
| **Gartenmitglied & Rolle** | Verknüpft eine Person mit einem konkreten *Garten* und legt ihre Rechte fest (`DEC-004`, `DEC-009`). Es gibt genau **zwei Rollen**: **Owner** (Vollzugriff; im MVP und später können **mehrere Owner** pro Garten existieren, z. B. Partner/Familie) und **Gast / Helfer** (*Read-Only + Fragen*, nach MVP, im Datenmodell mitgedacht). Der **Standardstart erfolgt lokal ohne Registrierung** als impliziter Owner; ein Nutzerkonto wird erst für Cloud-Sync, Online-Dienste oder spätere Freigaben benötigt. |
| **Gartenziel** | Persönliche Ausrichtung für Pflege und Entwicklung, zusammengesetzt aus **vordefinierten Kategorien** (z. B. *naturnah & insektenfreundlich*, *hoher Ertrag / Selbstversorgung*, *pflegeleicht*, *kinder-/haustierfreundlich*) plus optionalem **Freitext**, mit **einem priorisierten Hauptziel (Primärziel)**. Gartenziele auf Garten-Ebene gelten als **Default** und können für einzelne **Bereiche** sowie einzelne **Gartenelemente/Pflanzen** individuell ergänzt bzw. überschrieben werden. |
| **Standortfaktor** | Örtliche (statische) Umwelt- und Bodenbedingungen, insbesondere **Bodenbeschaffenheit** (z. B. lehmig, sandig, humos, pH), **Licht/Sonne**, **Feuchte/Wasserverfügbarkeit** (inkl. dauerhafter Besonderheiten wie Regenschatten oder Staunässe) sowie **Wind/Mikroklima**. Erfassung über einsteigerfreundliche Auswahlstufen plus optionales Detail-/Freitextfeld. **3-stufige Vererbung:** Garten (Default) → Bereich (Überschreibung) → Gartenelement (Überschreibung). *(Klar getrennt von der Z-Schicht sowie von dynamischen Wetterdaten wie aktuellen/kommenden Niederschlägen und Frost, die bei Online-Verbindung über die Wetter-API am Geo-Standort abgerufen werden.)* |
| **Bereich (Zone)** | Gliedernde, **flache** Teilfläche innerhalb eines *Gartens* (z. B. *Hochbeet 2*, *Vorgarten*, *Obstbaumwiese*, *Kräuterspirale*). Keine Verschachtelung (räumliche Überlappung auf der Karte ist erlaubt). Die 2D-Kartenform (`DEC-006`) ist optional und jederzeit nachzeichenbar. Kann eigene *Ziele*, *Standortfaktoren* und optional eine *Schicht* tragen sowie *Gartenelemente* aufnehmen. |
| **Gartenelement** | Konkretes Bestands-Objekt im Garten – entweder eine **Pflanze / Pflanzengruppe** (sowohl Einzelobjekt wie *Apfelbaum „Elstar“* als auch Gruppe/Fläche wie *Erdbeeren* mit optionaler Mengenangabe; auch vorläufig als *„unbekannter Strauch“* anlegbar und später verfeinerbar) oder eine pflege-/ökologierelevante **Struktur** (z. B. *Kompost*, *Regentonne*, *Teich*, *Trockenmauer*, *Nisthilfe*). *(Faustregel: Pflanzfläche für andere Pflanzen → Bereich; konkretes Objekt/Bepflanzung → Gartenelement.)* Zuordnung zu **0 oder 1 Bereich** (nie mehreren); 2D-Kartenform, *Schicht*, *Ziele* und *Standortfaktoren* sind optional. |
| **Schicht (Z-Ebene)** | Optionales vertikales Einzel-Attribut am **Gartenelement** oder **Bereich** (`DEC-006`, `DEC-007`) zur Abbildung räumlicher Überlagerungen. Genau **6 feste Schichten**: *Wurzel-/Zwiebelschicht*, *Bodenschicht*, *Kraut- & Beet-Schicht*, *Strauchschicht*, *Baumkrone* sowie *Vertikal / Rank- & Hochbereich*. *(Die Bodenbeschaffenheit gehört ausdrücklich zu den Standortfaktoren, nicht zur Z-Schicht.)* Im MVP fachlich/dialogisch nutzbar; visuelle 2,5D-Kartenfilter folgen nach dem MVP. |
| **Bestandsstatus** | Zeitliche Einordnung eines **Gartenelements** oder **Bereichs**: **Aktiv (Ist-Bestand)** *(MVP)*, **Entfernt / Beendet** *(MVP – abgestorben, gerodet, abgeerntet oder zurückgebaut; verlässt den aktiven Ist-Bestand, bleibt aber inklusive Zeitraum im Verlauf für Fruchtfolge und Rückblick erhalten)* sowie **Geplant** *(Ausbaustufe 1 / Karten-Planungsmodus nach `DEC-007`, im Datenmodell bereits mitgedacht)*. |
| **Garten-Dialog** | Kontextbezogenes, agentenfähiges Gespräch (Text, **Spracheingabe / Voice-to-Text** und optional Fotos) mit *BeetGeflüster* auf Basis von Bestand, Schicht, Verlauf (Gartenereignissen), Standortfaktoren, Zielen und – sofern verfügbar – Wetterdaten. Dient sowohl zum Fragen & Erklären als auch zum **direkten Anlegen und Ändern von Gartendaten via API-First-Tool-Calling** (`DEC-010` – normales Anlegen/Ergänzen direkt mit transparenter Änderungs-Zusammenfassung & Undo/Korrektur; destruktive Aktionen nur nach expliziter Bestätigung). Im MVP gibt es **einen fortlaufenden Dialog pro Garten** *(mehrere thematische Threads sowie Sprachausgabe folgen nach dem MVP)*. Neue KI-Antworten sind eine Online-Funktion; bereits geführte Dialoge werden lokal gespeichert und sind **offline nachlesbar** (`DEC-008`). |
| **Wissensbeitrag (Gartenwissen)** | Edukativer Eintrag in der **Wissensbasis** zu biologischen, ökologischen und gärtnerischen Zusammenhängen („Warum“, „Wie“ und Wirkprinzipien) in zwei Ausprägungen (`DEC-009`, `DEC-011`): **Kuratiert (global)** – nutzerübergreifendes Grundlagenwissen (z. B. Wachstumsgesetze, Mulch-Arten, Kompost/Heißrotte & C:N-Verhältnis, Prinzipien des Obstbaumschnitts), das als fester Bestand **immer (auch offline)** verfügbar und im MVP direkt als eigene Nachschlageliste durchstöberbar ist; **Individuell (gartenspezifisch)** – aus Dialogen für den konkreten Bestand und Standort entstandener Wissensbeitrag (z. B. Herbstschnitt bei Kiwi, Nussbaum vs. Apfelbaum), der zunächst privat für den Nutzer gilt *(und perspektivisch in den kuratierten Bestand einfließen kann)*. |
| **Aktivität** | Zentraler, einheitlicher Fachbegriff (`DEC-009`) für alle gärtnerischen Handlungen (z. B. Schneiden, Mulchen, Kleberinge anbringen, Weißkalk streichen, Pflanzen, Roden, Beet abräumen) mit den Zuständen **Vorgeschlagen** *(aus expliziter Ermittlung `J2`, Dialog oder Akuthilfe `J5`)*, **Offen** *(vom Nutzer übernommen oder manuell angelegt)*, **Erledigt** *(erzeugt automatisch ein Gartenereignis im Verlauf)* und **Verworfen** *(gemerkt, damit es nicht sofort wieder vorgeschlagen wird)*. Im MVP sowohl **einmalig** als auch **wiederkehrend** (z. B. jährlich über eine `ActivitySeries`-Vorlage mit konkreter Instanz pro Zyklus, `DEC-011`) mit konkretem Datum oder **flexiblem Zeitfenster** (z. B. *„Anfang Oktober bis Mitte November“*); Bezug auf **0..n** Bereiche/Gartenelemente (leer = gesamter Garten); offline verwalt- und abhakbar; verknüpft mit individuellen und/oder kuratierten *Wissensbeiträgen*. |
| **Gartenereignis (Ereignis)** | Datierter Eintrag über etwas, das im Garten passiert ist – bezogen auf **0..n** Bereiche/Gartenelemente (leer = gesamter Garten; vollständig **offline** erfass- und einsehbar nach `DEC-008`, `DEC-011`). Die zeitliche Übersicht aller Gartenereignisse bildet den **Verlauf** (Chronologie). Unterstützt neben dem genauen Datum auch **rückwirkende und grobe historische Zeitangaben** (z. B. *„Herbst 2024“*) zum Nachtragen bestehender Bestände und Vorjahreskulturen. Genau **3 Kategorien**: **Erledigte Aktivität** *(inkl. Pflanzen, Roden, Beet abräumen, Pflegeschritte)*, **Beobachtung** *(inkl. Austrieb, Blüte, Wuchs, Nützlinge, Wetterschäden sowie Symptome/Krankheiten/Befunde aus `J5`)* und **Ernte** *(Zeitpunkt, grobe Menge/Qualität, Notiz)*. |
| **Synchronisationsstand** | Abgleichstatus zwischen primärer lokaler Speicherung auf dem Endgerät und optionaler Cloud-Speicherung (`DEC-008`), z. B. *Nur lokal*, *Synchronisiert*, *Lokale Änderungen offen* oder *Sync-Fehler / Konflikt*. Die Synchronisation erfolgt **immer nur explizit** durch den Nutzer und gleicht nach Konto-Anmeldung **sämtliche Gärten des Kontos inklusive Fotos** ab. |

## 2. Zentrale Entitäten & Beziehungen (`DEC-011`)

### 2.1 ER-Diagramm

```mermaid
erDiagram
    UserAccount ||--o{ GardenMembership : "hat"
    Garden ||--o{ GardenMembership : "erteilt Rolle"

    Garden ||--o{ Area : "gliedert sich in"
    Garden ||--o{ GardenElement : "enthaelt"
    Area |o--o{ GardenElement : "nimmt auf (0..1)"

    Garden ||--|{ GoalProfile : "Default und Overrides"
    Garden ||--o{ SiteProfile : "Default und Overrides"

    Garden ||--o{ ActivitySeries : "plant wiederkehrend"
    ActivitySeries |o--o{ Activity : "erzeugt Zyklus-Instanz"
    Garden ||--o{ Activity : "hat"
    Activity ||--o{ ActivityTarget : "bezieht sich auf (0..n)"
    ActivitySeries ||--o{ ActivityTarget : "bezieht sich auf (0..n)"
    Area |o--o{ ActivityTarget : "Ziel (optional)"
    GardenElement |o--o{ ActivityTarget : "Ziel (optional)"

    Garden ||--o{ GardenEvent : "protokolliert"
    Activity |o--o| GardenEvent : "erzeugt bei Erledigung"
    GardenEvent ||--o{ GardenEventTarget : "bezieht sich auf (0..n)"
    Area |o--o{ GardenEventTarget : "Ziel (optional)"
    GardenElement |o--o{ GardenEventTarget : "Ziel (optional)"

    Garden |o--o{ KnowledgeEntry : "individuell (NULL = global)"
    Activity ||--o{ ActivityKnowledgeLink : "verlinkt"
    ActivitySeries ||--o{ ActivityKnowledgeLink : "verlinkt"
    KnowledgeEntry ||--o{ ActivityKnowledgeLink : "vermittelt Wissen"

    Garden ||--o{ GardenDialog : "fuehrt (MVP: 1)"
    GardenDialog ||--o{ DialogMessage : "enthaelt"
    DialogMessage ||--o{ AgentAction : "protokolliert Tool-Call"

    Garden ||--o{ MediaAsset : "speichert Fotos"
    MediaAsset ||--o{ MediaLink : "verknuepft wiederverwendbar"
```

### 2.2 Gemeinsame Local-First- & Sync-Konvention (`DEC-008`)

Alle synchronisierbaren Domänen-Entitäten (alle Entitäten außer global kuratierten `KnowledgeEntry`-Einträgen mit `kind = curated_global`, die über die App/Wissensbasis ausgeliefert werden) führen einheitliche Metadaten:

| Feld | Typ / Werte | Zweck |
| :--- | :--- | :--- |
| `id` | `uuid` (lokal generierbar, z. B. UUIDv7) | Eindeutige ID ohne Server-Abhängigkeit (vollständig offline anlegbar) |
| `created_at` / `updated_at` | `datetime` (UTC) | Änderungszeitpunkt & Sortierung |
| `deleted_at` | `datetime` (nullable) | Soft-Delete / Tombstone für saubere Sync-Übertragung bei echtem Löschen |
| `sync_status` | `local_only` \| `synced` \| `pending_changes` \| `conflict` | Sichtbarer Abgleichstatus zwischen Gerät und Cloud |
| `local_version` / `server_version` | `int` | Optimistische Konflikterkennung beim expliziten Cloud-Sync *(Detailkonzept in `04`, siehe `Q-002`)* |

### 2.3 Entitäten-Katalog

#### Konto & Zugriff
| Entität | Fachbegriff | Zentrale Attribute | Beziehungen & Hinweise |
| :--- | :--- | :--- | :--- |
| **`UserAccount`** | Nutzerkonto | `id`, `email`, `display_name`, `created_at` | Beim lokalen Erststart **optional** (`DEC-008`, `DEC-009`); erforderlich erst bei explizitem Cloud-Sync oder späteren Freigaben. |
| **`GardenMembership`** | Gartenmitglied & Rolle | `id`, `garden_id`, `user_id`, `role` (`owner` \| `guest`) | `n:m` zwischen `UserAccount` und `Garden`. Unterstützt mehrere gleichberechtigte `owner` sowie perspektivisch `guest` (*Read-Only + Fragen*, `DEC-004`, `DEC-009`). Im rein lokalen Modus agiert das Gerät als impliziter `owner`. |

#### Garten-Struktur, Raummodell & 3-stufige Vererbung
| Entität | Fachbegriff | Zentrale Attribute | Beziehungen & Hinweise |
| :--- | :--- | :--- | :--- |
| **`Garden`** | Garten | `id`, `name`, `geo_center` (optional), `geo_boundary` (optional, 2D-Polygon), `notes` | Genau **eine zusammenhängende Fläche**. Geo-Bezug ist zu Beginn optional und schaltet Karten- und Wetterbezug frei (`DEC-006`, `DEC-009`). |
| **`Area`** | Bereich (Zone) | `id`, `garden_id`, `name`, `geometry_2d` (optional: Kreis/Oval/Rechteck/Freiform), `z_layer` (optional, 6 feste Werte), `inventory_status` (`active` \| `removed` \| `planned`), `active_from`, `removed_at`, `planned_period`, `notes` | **Flach** (keine Verschachtelung von Bereichen); räumliche Überlappung auf der 2D-Karte ist erlaubt. |
| **`GardenElement`** | Gartenelement | `id`, `garden_id`, `area_id` (nullable), `element_type` (`plant_single` \| `plant_group` \| `structure`), `display_name`, `common_name`, `botanical_name`, `cultivar`, `external_species_ref`, `quantity_note`, `geometry_2d` (optional), `z_layer` (optional, 6 feste Werte), `inventory_status` (`active` \| `removed` \| `planned`), `active_from`, `active_from_precision`, `removed_at`, `planned_period`, `notes` | Gehört zu genau 1 `Garden` und zu **0 oder 1** `Area`. Botanische/Sorten-Angaben liegen direkt als optionale Attribute am Element (`DEC-011`), sodass provisorische Namen (*„unbekannter Strauch“*) und schrittweise Verfeinerung ohne starren Arten-Katalog funktionieren. `z_layer`-Werte: `root_bulb`, `ground`, `herb_bed`, `shrub`, `canopy`, `vertical_climbing`. |
| **`GoalProfile`** | Gartenziel | `id`, `garden_id`, `scope_type` (`garden` \| `area` \| `element`), `area_id` (nullable), `element_id` (nullable), `goal_categories` (Liste), `primary_goal` (1 priorisiertes Hauptziel), `free_text`, `inheritance_mode` (`override` \| `extend`) | **3-stufige Vererbung:** Auf `garden`-Ebene als Default verpflichtend (inkl. 1 `primary_goal`); auf `area`- und `element`-Ebene optional als Ergänzung (`extend`) oder Überschreibung (`override`). |
| **`SiteProfile`** | Standortfaktor | `id`, `garden_id`, `scope_type` (`garden` \| `area` \| `element`), `area_id` (nullable), `element_id` (nullable), `soil_type`, `soil_ph`, `soil_note`, `sun_exposure`, `moisture`, `wind_microclimate`, `notes` | **3-stufige Vererbung:** Jedes gesetzte Feld überschreibt die übergeordnete Ebene (`Element > Bereich > Garten`). Klar getrennt von `z_layer` und dynamischen Wetterdaten. |

#### Aktivitäten, Wiederholungen & Verlauf (Gartenereignisse)
| Entität | Fachbegriff | Zentrale Attribute | Beziehungen & Hinweise |
| :--- | :--- | :--- | :--- |
| **`ActivitySeries`** | Wiederkehrende Aktivitäts-Vorlage | `id`, `garden_id`, `title`, `description`, `recurrence_rule` (z. B. jährlich/saisonal/Intervall), `window_template` (z. B. *Anfang Oktober – Mitte November*), `is_active` | Vorlage für wiederkehrende saisonale Aufgaben (`DEC-009`, `DEC-011`). Erzeugt pro Zyklus eine konkrete `Activity`-Instanz, sodass einzelne Jahre angepasst, erledigt oder ausgelassen werden können, ohne die Serie zu verändern. |
| **`Activity`** | Aktivität | `id`, `garden_id`, `series_id` (nullable), `title`, `description`, `status` (`suggested` \| `open` \| `done` \| `dismissed`), `priority`, `due_date` (optional), `window_start`, `window_end`, `window_label`, `source` (`explicit_discovery` \| `dialog` \| `acute_help` \| `manual` \| `series`), `completed_at`, `dismissed_at`, `dismiss_reason` | Konkrete einmalige oder aus einer Serie abgeleitete Aktivität. Unterstützt konkretes Datum **oder** flexibles Zeitfenster. Beim Abschließen (`done`) entsteht automatisch ein verknüpftes `GardenEvent` der Kategorie `completed_activity`. |
| **`ActivityTarget`** | Aktivitäts-Zielbezug | `id`, `activity_id` (nullable), `series_id` (nullable), `area_id` (nullable), `element_id` (nullable) | Flexible **`0..n`-Zielzuordnung** innerhalb desselben Gartens (`DEC-011`): kein Eintrag = gesamter Garten; 1 Eintrag = Standardfall; mehrere Einträge = Sammel-Aktivität (z. B. *„alle 3 Obstbäume kalken“*). |
| **`GardenEvent`** | Gartenereignis | `id`, `garden_id`, `category` (`completed_activity` \| `observation` \| `harvest`), `activity_id` (nullable, `1:0..1`), `title`, `notes`, `occurred_at`, `date_precision` (`exact` \| `month` \| `season` \| `year`), `date_label` (z. B. *„Herbst 2024“*), `harvest_amount_note`, `harvest_quality` | Einzelnes Ereignis im Gartenleben (`DEC-011`). Die zeitlich sortierte Liste aller `GardenEvent`-Einträge bildet den **Verlauf** (Chronologie) für Garten, Bereich oder Element. Unterstützt rückwirkende und grobe historische Datierungen. |
| **`GardenEventTarget`** | Ereignis-Zielbezug | `id`, `event_id`, `area_id` (nullable), `element_id` (nullable) | Flexible **`0..n`-Zielzuordnung** innerhalb desselben Gartens (leer = gesamter Garten, z. B. *„erster Spätfrost“*; 1..n = konkrete Bereiche/Elemente). |

#### Wissensbasis & Medien
| Entität | Fachbegriff | Zentrale Attribute | Beziehungen & Hinweise |
| :--- | :--- | :--- | :--- |
| **`KnowledgeEntry`** | Wissensbeitrag | `id`, `kind` (`curated_global` \| `individual_garden`), `garden_id` (NULL bei `curated_global`), `title`, `summary`, `content_md`, `topic_tags`, `source_message_id` (optional) | Zweistufige **Wissensbasis (Gartenwissen)** (`DEC-009`, `DEC-011`): globale kuratierte Grundlagen sind immer offline verfügbar und direkt durchstöberbar; individuelle Beiträge entstehen gartenspezifisch (z. B. aus Dialogen). |
| **`ActivityKnowledgeLink`** | Wissens-Verknüpfung | `activity_id` (nullable), `series_id` (nullable), `knowledge_entry_id` | `n:m`-Zuordnung: Eine Aktivität (oder Serie) kann gleichzeitig auf mehrere kuratierte Grundlagenbeiträge und individuelle Wissensbeiträge verweisen. |
| **`MediaAsset`** | Foto / Medium | `id`, `garden_id`, `local_uri`, `remote_uri` (optional), `mime_type`, `captured_at`, `caption` | Speichert Fotos primär lokal (`local_uri`) und gleicht sie beim expliziten Cloud-Sync mit `remote_uri` ab (`DEC-008`, `DEC-009`). |
| **`MediaLink`** | Medien-Verknüpfung | `id`, `media_id`, `target_type` (`garden` \| `area` \| `element` \| `event` \| `dialog_message`), `target_id`, `is_cover`, `sort_order` | Macht Fotos ohne Binär-Duplikate wiederverwendbar – z. B. kann ein in `J5` im Dialog hochgeladenes Foto direkt zusätzlich an das erkannte `GardenElement` und das gespeicherte `GardenEvent` (*Beobachtung*) gehängt werden. |

#### Garten-Dialog & Agenten-Aktionen (`DEC-010`)
| Entität | Fachbegriff | Zentrale Attribute | Beziehungen & Hinweise |
| :--- | :--- | :--- | :--- |
| **`GardenDialog`** | Garten-Dialog | `id`, `garden_id`, `title`, `is_default` | Im MVP genau **1 fortlaufender Dialog** pro Garten (`is_default = true`); die `1:n`-Beziehung bereitet spätere thematische Threads ohne Schema-Bruch vor (`DEC-009`). |
| **`DialogMessage`** | Dialog-Nachricht | `id`, `dialog_id`, `sender` (`user` \| `assistant` \| `system`), `input_mode` (`text` \| `voice_transcript`), `content`, `weather_context_available`, `created_at` | Lokal gespeichert und offline nachlesbar (`DEC-008`). Bildet Text- wie auch Spracheingaben (`DEC-010`) sowie Foto-Anhänge (via `MediaLink`) ab. |
| **`AgentAction`** | Agenten-Aktion (Tool-Call) | `id`, `message_id`, `tool_name`, `action_class` (`read` \| `write` \| `destructive`), `status` (`executed` \| `pending_confirmation` \| `undone` \| `rejected` \| `failed`), `target_entity_type`, `target_entity_id`, `summary_text`, `before_snapshot`, `after_snapshot`, `confirmed_at`, `undone_at` | Persistiert API-First-Tool-Calls des Agenten am Dialogverlauf (`DEC-010`, `DEC-011`). Liefert die Datengrundlage für transparente Änderungs-Zusammenfassungen (auch offline nachlesbar), explizite Bestätigungen bei destruktiven Aktionen und 1-Schritt-Undo. |

*(Hinweis zur API-First-Fähigkeit `DEC-010`: Alle Schreib- und Lese-Operationen auf diesen Entitäten laufen über dieselbe typisierte Domänen-/Command-Schicht für UI und Agenten-Tool-Calling; der konkrete Tool-Katalog folgt in Modul `04.3`, siehe `Q-003`.)*

## 3. Zustände & Lebenszyklen

### 3.1 Bestandsstatus (`Area` & `GardenElement`)

```mermaid
stateDiagram-v2
    [*] --> active : Anlage im MVP
    [*] --> planned : Anlage im Planungsmodus (nach MVP)
    planned --> active : Umgesetzt / gepflanzt
    planned --> [*] : Planung verworfen (geloescht)
    active --> removed : Entfernen / Beenden (removed_at setzen)
    removed --> active : Reaktivieren (removed_at leeren)
```

- **Standard-Lebensende (`active → removed`):** Abgestorbene, gerodete, abgeerntete oder zurückgebaute Elemente/Bereiche verlassen den aktiven Ist-Bestand, bleiben aber samt Zeitraum (`active_from` – `removed_at`) und zugehörigen `GardenEvent`-Einträgen im Verlauf für Fruchtfolge und Rückblick erhalten (`DEC-008`, `01.4`). Per Agenten-Tool-Call gilt dieser Übergang als **destruktiv** und erfordert immer eine explizite Bestätigung (`DEC-010`).
- **Keine stille Zwangs-Kaskade bei `Area`:** Wird ein Bereich auf `removed` gesetzt, während noch aktive `GardenElement`-Einträge zugeordnet sind, entscheidet der Nutzer explizit (UI-Dialog bzw. Agenten-Bestätigung), ob die enthaltenen Elemente ebenfalls auf `removed` gesetzt oder aus dem Bereich gelöst werden (`area_id = NULL`, Status bleibt `active`).
- **Reaktivierung (`removed → active`):** Erlaubt (z. B. wenn eine totgeglaubte Staude wieder austreibt oder der Status versehentlich gesetzt wurde). `removed_at` wird geleert; bestehende `GardenEvent`-Einträge im Verlauf bleiben unverändert erhalten.
- **Echtes Löschen (`deleted_at`, Querschnitt):** Separater Ausnahmefall für versehentlich oder doppelt angelegte Einträge – niemals identisch mit `removed`, immer nur nach expliziter Bestätigung (setzt einen Sync-Tombstone `deleted_at` gemäß Abschnitt `2.2`).

### 3.2 `Activity` & `ActivitySeries`

```mermaid
stateDiagram-v2
    [*] --> suggested : Ermittlung (J2) / Dialog / Akuthilfe (J5)
    [*] --> open : Manuell / Agent / neue Serien-Instanz
    suggested --> open : Uebernehmen (optional als ActivitySeries)
    suggested --> dismissed : Verwerfen (gemerkt)
    open --> done : Abschliessen (+ GardenEvent, ggf. Folge-Instanz)
    open --> dismissed : Auslassen / Verwerfen (ggf. Folge-Instanz)
    done --> open : Rueckgaengig / Wiedereroeffnen
    dismissed --> open : Wiedereroeffnen
```

- **Automatische Ereignis-Erzeugung (`open → done`):** Beim Abschließen wird `completed_at` gesetzt und automatisch ein verknüpftes `GardenEvent` der Kategorie `completed_activity` (mit denselben Zielbezügen) im Verlauf erzeugt.
- **Wiederkehrende Serien (`ActivitySeries`):**
  - Eine Serie trägt den zweizuständigen Schalter `is_active = true` *(aktiv)* ↔ `is_active = false` *(pausiert/beendet)*.
  - Solange `is_active = true`, erzeugt sowohl das Abschließen (`open → done`) als auch das bewusste Auslassen (`open → dismissed`) einer Serien-Instanz automatisch die **nächste Zyklus-Instanz** im Status `open` für das folgende Zeitfenster (mit übernommenen Standard-Targets und Wissens-Links).
  - Das Pausieren/Beenden einer Serie (`is_active = false`) stoppt die Erzeugung neuer Instanzen, erhält aber alle bestehenden Instanzen und `GardenEvent`-Einträge.
- **Wiedereröffnen (`done → open`, `dismissed → open`):**
  - Erlaubt für versehentliches Abhaken oder Verwerfen (`completed_at` bzw. `dismissed_at` wird geleert).
  - Bei `done → open` wird das automatisch erzeugte `GardenEvent` zurückgenommen; wurden dort bereits manuell Notizen oder Fotos ergänzt, fragt die App nach, ob das Ereignis entfernt oder als eigenständiges Ereignis entkoppelt behalten werden soll.
  - Um Duplikate zu vermeiden, wird beim Rückgängigmachen einer Serien-Instanz (`done → open` / `dismissed → open`) eine ggf. bereits erzeugte, noch unbearbeitete Folge-Instanz derselben Serie wieder zurückgenommen.

### 3.3 `AgentAction` (API-First-Tool-Calling, `DEC-010`)

```mermaid
stateDiagram-v2
    [*] --> executed : read oder write erfolgreich
    [*] --> failed : read oder write fehlgeschlagen
    [*] --> pending_confirmation : destructive Tool-Call (DEC-010)
    pending_confirmation --> executed : Nutzer bestaetigt
    pending_confirmation --> failed : Ausfuehrung fehlgeschlagen
    pending_confirmation --> rejected : Nutzer lehnt ab
    executed --> undone : 1-Schritt-Undo (write / reversibel destructive)
```

- **`read`:** Wird direkt ausgeführt (`executed` oder `failed`); kein Undo erforderlich.
- **`write` (Anlegen / Ergänzen / Aktualisieren):** Wird direkt ausgeführt (`executed` mit `before_snapshot`/`after_snapshot` und sichtbarer Änderungs-Zusammenfassung) oder schlägt bei Validierungsfehlern fehl (`failed`). Über **1-Schritt-Undo** (`executed → undone`, setzt `undone_at`) wird der Zustand vor der Aktion wiederhergestellt.
- **`destructive` (`removed` setzen / echtes Löschen):** Startet **immer** in `pending_confirmation` und verändert niemals Daten vor einer expliziten Nutzer-Bestätigung (`confirmed_at`). Nach Ablehnung endet die Aktion in `rejected`; nach Bestätigung und Ausführung (`executed`) ist `executed → undone` möglich, sofern die Operation fachlich reversibel ist (z. B. `removed → active` oder Zurücknehmen eines Soft-Deletes).

### 3.4 `SyncStatus` (Local-First & expliziter Cloud-Sync, `DEC-008`)

```mermaid
stateDiagram-v2
    [*] --> local_only : Lokal angelegt (offline / ohne Konto)
    local_only --> synced : Erster expliziter Cloud-Sync erfolgreich
    synced --> pending_changes : Lokale Aenderung oder Soft-Delete
    pending_changes --> synced : Expliziter Cloud-Sync ohne Konflikt
    pending_changes --> conflict : Expliziter Cloud-Sync erkennt Versionskonflikt
    conflict --> pending_changes : Lokal aufgeloest (Sync ausstehend)
    conflict --> synced : Konflikt direkt abgeglichen
```

- **Kein automatischer Hintergrund-Abgleich:** Übergänge in Richtung `synced` oder `conflict` erfolgen ausschließlich bei einer **explizit ausgelösten** Synchronisation nach Konto-Anmeldung (sämtliche Gärten des Kontos inkl. `MediaAsset`-Dateien).
- **Transiente Fehler:** Schlägt ein expliziter Sync wegen Netzverlust oder nicht erreichbarem Server fehl, verbleibt die Entität verlustfrei in `local_only` bzw. `pending_changes`, und die UI zeigt einen klaren Sync-Fehlerhinweis.
- **Konfliktauflösung (`conflict`):** Wird ausgelöst, wenn `server_version` beim Sync von der lokal bekannten Basisversion abweicht (z. B. Zweitgerät oder später weiterer Owner). Die technische Konfliktauflösungs-Strategie wird in Modul `04` ausgearbeitet (`Q-002`).

## 4. Fachregeln & Validierungen

Grundprinzip für alle Validierungen ist die klare Trennung zwischen **harten Invarianten** (blockierend – verhindern Datenkorruption, Rechteverletzungen und Sicherheitsverstöße) und **weichen Hinweisen** (tolerant gegenüber typischen Realwelt-Unschärfen im Garten).

### 4.1 Pflichtfelder & strukturelle Invarianten *(hart blockierend)*
- **Minimaler Garten-Start:** `Garden.name` darf nicht leer sein; jeder Garten besitzt genau ein Default-`GoalProfile` (`scope_type = garden`) mit mindestens einer Zielkategorie oder Freitext sowie genau einem priorisierten Hauptziel (`primary_goal`). Der Geo-Bezug (`geo_center` / `geo_boundary`) bleibt optional.
- **Bereiche & Gartenelemente:** `Area.name` und `GardenElement.display_name` dürfen nicht leer sein. Bereiche sind strikt flach (keine Parent-Area-Verschachtelung). Ist `GardenElement.area_id` gesetzt, muss die referenzierte `Area` zu derselben `garden_id` gehören. `z_layer` akzeptiert ausschließlich die 6 festen Schichten (`root_bulb`, `ground`, `herb_bed`, `shrub`, `canopy`, `vertical_climbing`).
- **Strikte Garten-Isolation:** Sämtliche Verknüpfungen innerhalb eines Gartens (`ActivityTarget`, `GardenEventTarget`, `Activity.series_id`, `MediaLink` auf Garten-Entitäten) müssen konsistent dieselbe `garden_id` referenzieren.
- **Saubere Link-Integrität:**
  - `ActivityTarget` und `ActivityKnowledgeLink` referenzieren jeweils eine `activity_id` **oder** eine `series_id` (nie beides leer).
  - `ActivityTarget` und `GardenEventTarget` referenzieren jeweils entweder `area_id` **oder** `element_id` (nicht beides gleichzeitig). Ein fehlender Target-Eintrag bedeutet ausdrücklich **gesamter Garten**.
- **Wissensbasis (`KnowledgeEntry`):** Bei `kind = curated_global` gilt zwingend `garden_id IS NULL` und strikter **Read-Only-Schutz** für Nutzer; bei `kind = individual_garden` ist `garden_id` verpflichtend.
- **Dialog-Scope (MVP):** Im MVP existiert pro `Garden` genau ein Default-`GardenDialog` (`is_default = true`).

### 4.2 3-stufige Vererbungsregeln (`Element > Bereich > Garten`)
- **`SiteProfile` (Standortfaktoren):** Die effektiven Standortfaktoren eines Elements werden feldweise kaskadiert berechnet (`Element` überschreibt `Bereich`, `Bereich` überschreibt `Garten`). Leere Felder (`NULL`) erben transparent von der nächsthöheren Ebene.
- **`GoalProfile` (Gartenziele):**
  - Auf `garden`-Ebene gilt der Pflicht-Default (inkl. `primary_goal`).
  - Auf `area`- und `element`-Ebene ergänzt `inheritance_mode = extend` die geerbten Zielkategorien (ein lokal gesetztes `primary_goal` überschreibt dabei die lokale Priorität); `inheritance_mode = override` ersetzt die geerbte Zielausrichtung für diesen Bereich bzw. dieses Element vollständig.
- **Zielkonflikte:** Stehen Ziele im Spannungsfeld (z. B. maximaler Ertrag vs. minimaler Pflegeaufwand), priorisiert *BeetGeflüster* das jeweils wirksame `primary_goal` und benennt den Konflikt samt Abwägungsoptionen transparent.

### 4.3 Zeit-, Aktivitäts- & Ereignisregeln
- **Harte Zeit- & Kategorienregeln:**
  - Bei Aktivitäten mit Zeitfenster gilt `window_end >= window_start` (sofern beide gesetzt sind).
  - `Activity.status = done` setzt zwingend `completed_at` und erzeugt genau ein verknüpftes `GardenEvent` mit `category = completed_activity`.
  - `Activity.status = dismissed` setzt zwingend `dismissed_at`.
  - `ActivitySeries` benötigt eine gültige `recurrence_rule`.
  - Erntefelder (`harvest_amount_note`, `harvest_quality`) sind ausschließlich bei `GardenEvent.category = harvest` zulässig.
- **Saison-/Kontextbezogene Sperre bei verworfenen Vorschlägen (`dismissed`):**
  - Verworfene Aktivitäten werden inklusive `dismissed_at` und optionalem `dismiss_reason` an den Kontext der Aktivitätenermittlung (`J2`) übergeben.
  - In **derselben Saison bei unveränderter Lage** werden sie nicht erneut vorgeschlagen. Bei Beginn einer neuen Saison, geänderten Zielen/Standortbedingungen oder expliziter Nachfrage durch den Nutzer dürfen sie wieder vorgeschlagen werden *(sofern im Grund/Präferenz kein dauerhaftes Ablehnen vermerkt ist)*.
- **Weiche Hinweise *(tolerant gegenüber Realwelt-Unschärfen)*:**
  - Grobe und rückwirkende historische Zeitangaben (`date_precision = month | season | year`, z. B. *„Herbst 2024“*) sowie zeitliche Überschneidungen mit ungefähren Bestandszeiträumen (`active_from` / `removed_at`) werden nicht hart blockiert, sondern höchstens mit einem dezenten Plausibilitätshinweis begleitet.
  - 2D-Geometrien von Bereichen oder Elementen (z. B. überhängende Baumkrone oder ein schattenwerfender Nachbarbaum am Zaun) dürfen leicht über `Garden.geo_boundary` hinausragen (optionaler Hinweis, kein harter Abbruch).

### 4.4 Rollen-, Zugriffs- & API-First-/Agenten-Regeln (`DEC-004`, `DEC-009`, `DEC-010`)
- **Identische Validierung für UI & Agent:** Sämtliche Lese-, Schreib- und Lösch-Operationen nutzen dieselbe API-First-Domänenschicht und erzwingen identische harte Invarianten – ungültige Agenten-Tool-Calls schlagen kontrolliert mit `AgentAction.status = failed` fehl.
- **Owner-Schutz & Gast-Grenze:**
  - Ein synchronisierter `Garden` darf niemals seinen letzten `owner` verlieren (Entfernen oder Herabstufen des letzten `owner` ist hart blockiert).
  - Die Rolle `guest` darf ausschließlich `read`-Operationen und Dialog-Fragen ausführen; alle `write`- und `destructive`-Operationen (sowohl über UI als auch über Agenten-Tool-Calls) sind hart blockiert.
- **Abgestufte Agenten-Absicherung:**
  - Normale `write`-Tool-Calls werden direkt ausgeführt, müssen aber zwingend eine persistierte `AgentAction` inkl. `before_snapshot`, `after_snapshot` und `summary_text` für Transparenz und 1-Schritt-Undo erzeugen.
  - `destructive`-Tool-Calls (`removed` setzen, echtes Löschen via `deleted_at`) sind ohne explizite Nutzer-Bestätigung (`confirmed_at`) hart blockiert.
  - Bei mehrdeutigen Bezügen (z. B. zwei ähnlich benannte Beete oder unklare Spracheingabe) darf der Agent keine stillen Annahmen treffen, sondern muss gezielt nachfragen.

### 4.5 Sicherheits-, Rechts- & Offline-Grenzen (`01.4`, `DEC-008`)
- **Giftpflanzen & Essbarkeit:** Keine Verzehr-Freigabe; bei Pflanzenbestimmungen (`J5`) mit möglicher Verwechslungsgefahr zu giftigen Arten ist ein prominenter Warnhinweis verpflichtend, und Unsicherheiten sind stets transparent auszuweisen.
- **Pflanzenschutz & Rechtshinweise:** Keine rechtsverbindliche Freigabe oder Anwendungsempfehlung für chemische Pflanzenschutzmittel; Hinweise auf regionale Schutzzeiten (z. B. Vogelschutz/Heckenschnitt) bleiben ausdrücklich unverbindlich edukativ.
- **Local-First & Graceful Degradation:** Fehlende Netzverbindung blockiert ausschließlich Online-Funktionen (neue KI-Antworten, Foto-Analyse, Wetterdaten, expliziter Cloud-Sync), niemals lokale Lese- oder Schreiboperationen. Fehlender Geo-Bezug oder eine nicht erreichbare Wetter-API blockieren weder `J1` noch `J2`/`J5`, sondern führen lediglich zum transparenten Hinweis *„ohne aktuelle Wetterdaten“*.

## 5. Offene Punkte

Siehe [open-questions.md](./open-questions.md).
