# Readme

## Aktueller Quellstand: 0.2.7 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/prrp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.2.6 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

Für Ambient und MusicRP im RPTextStudio (ab 2.3.0 über „Persönliche Texte“ als neue lokalisierte persönliche Schlüssel anlegbar):

- `AMBIENT_DEFAULT`: eigene Ambient-Pooltexte in der gewählten RP-Ausgabesprache.
- `MUSIC_HEAL` (Beispiel): eigener MusicRP-Pool für einen bestehenden Zauberschlüssel, nur bei aktiviertem MusicRP und erfolgreicher Zufallsprüfung. Normale persönliche Zaubertexte bleiben vorrangig.
- Ambient-Texte ohne Zielplatzhalter; MusicRP-Texte ebenfalls ohne Ziel-/Begleiterplatzhalter. `%%` ergibt ein Prozentzeichen. Sternchen-Emotes nutzen den bestehenden Ausgabeweg.
- Die Sonderpools sind in der bestehenden persönlichen Schlüsselsammlung gespeichert und können über deren gewöhnliche manuelle Textfunktion weiterhin ausdrücklich aufgerufen werden. Keine automatische neue Chat-Ausgabe. Leere/ungültige Pools oder nicht ausgewählte Sprachen ändern nichts an der Standardauswahl.

## Historischer Quellstand: 0.2.5 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `PriesterRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

### Sprachbezogene persönliche Textpools

Bei geschlossenem WoW die charakterbezogene SavedVariables-Datei zunächst sichern. Optionaler zusätzlicher Eintrag innerhalb der vorhandenen DB (Beispiel, keine vollständige Datei):

```lua
personalTextsByLocale = {
    deDE = { RENEW = { "Mein eigener RP-Text." } },
    enUS = { RENEW = { "My own RP line." } },
    frFR = { RENEW = { "Mon texte RP." } },
},
```

Flache Listen oder `ziel`/`gruppe`-Pools; `%s` nur bei erlaubtem Ziel, `%%` für Prozentzeichen. Ungültige Zeilen (Steuerzeichen, Chat-Markup, fehlendes Ziel, leer oder über 255 Bytes) werden bei der neuen Auswahl übersprungen. Alte Pools bleiben sprachunabhängig und unverändert. `list` des jeweiligen AddOns enthält die Schlüssel der aktuellen Ausgabesprache und alte persönliche Schlüssel. Persönliche Ambient-/MusicRP-Poolverwaltung und Ergänzungsmodus folgen später.


## Historischer Quellstand: 0.2.4 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.2.3 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.2.2 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: Version `0.2.1`

Sühne (`PENANCE`) und Magiebann (`DISPEL_MAGIC`) berücksichtigen freundliche und feindliche Ziele in DE/EN/FR. `POWER_INFUSION` besitzt zielneutrale Standardtexte für Selbstanwendung; bei einem gültigen freundlichen Ziel bleibt der bisherige Zielpool erhalten. Alle 62 allgemeinen RP-Schlüssel und 77 spezifischen Volks-Pools je Sprache bleiben bestehen. Keine neuen Cast-Zuordnungen, Events oder automatischen Chat-Ausgaben. Siehe [Zauberschlüssel-Audit](docs/SPELL_KEY_AUDIT.md).

## Historischer Quellstand: Version `0.2.0`

Redaktionelle Inhaltswelle: elf vorhandene Volksprofile mit jeweils sieben individuell verfassten Fähigkeitspools (Schild, Erneuerung, Schattenwort: Schmerz, Auferstehung, Innerer Fokus, Heilen, Gedankenschlag) in DE/EN/FR. Die pauschale Zuordnung identischer Schul-Pools zu 56 Fähigkeiten entfällt. Fähigkeiten ohne individuellen Rassenpool verwenden ihren allgemeinen, fähigkeitsspezifischen Pool. Die alten Schulmotive werden ohne Duplikate in Ambient übernommen. Zusätzlich 24 allgemeine Fähigkeiten und manuelle Szenen mit zwei eigenen Varianten je Sprache vertieft; alle 62 allgemeinen RP-Schlüssel bleiben erhalten. Das ist eine bewusste Verringerung der nominellen Rassen-Schlüsselabdeckung zugunsten tatsächlicher Individualität, keine vollständige Volk/Klasse-Matrix. Zielregeln, persönliche Texte, Chat, Events und SavedVariables bleiben unverändert. Ingame-Abnahme offen.

## Historischer Quellstand: Version `0.1.5`

Gemeinsame Konsolenhilfe, Status und Debug, Sprachalias `lang` und lesende Einstellungsabfragen für chance, cooldown, racial, language/lang und channel. Diagnose bleibt lokal; keine neuen Events oder Chat-Automatik. Bestehende Makros und Einstellungen bleiben erhalten.

## Aktueller Quellstand: Version `0.1.4`

Persönliche Textpools in `PriesterRP_CharacterDB.personalTexts` haben Vorrang vor MusicRP, Rassen- und Standardtexten. Beispiel (SavedVariables bei beendetem Spiel bearbeiten, vorher sichern):

```lua
personalTexts = {
    RENEW = { ziel = {"Licht fuer %s!"}, gruppe = {"Licht bereit!"} },
    FADE = {"*tritt in den Schatten.*"},
    PRIVATE_NOTE = {"Eine eigene Szene."},
},
```

Flache Listen und strukturierte Pools sind möglich. `%s` wird nur für ein gültiges, zur Fähigkeit passendes Ziel ersetzt; `%%` steht für ein Prozentzeichen. Ungültige Zeilen werden übersprungen; ohne brauchbare persönliche Zeile greifen die bestehenden Textpools. Eigene Schlüssel erscheinen in `/prrp list` und sind manuell aufrufbar. Die vorhandenen Klassen-, Chance-, Cooldown- und Ambient-Regeln bleiben erhalten. Die Pools sind pro Charakter, nicht pro Sprache. RPTextStudio-Oberfläche und Ingame-Abnahme werden separat geprüft.

## Historischer Quellstand 0.1.3: Mehrsprachige Zauber- und Ambient-Stimmen (Entwurf)

In der nächsten Entwicklungsstufe der RP-AddOn-Familie ergänzt `locales/<Sprache>/VoicesExpansion.lua` die bestehenden Textpools **additiv** in `deDE`, `enUS` und `frFR`. Die neue Datei wird erst nach `Texts.lua` und `Ambient.lua` geladen, damit die Tabellen bereits existieren. Eigene Textänderungen bleiben erhalten.

- Fünf Kernfähigkeiten: `RESURRECTION`, `RENEW`, `POWER_WORD_SHIELD`, `SHADOW_WORD_PAIN`, `FADE`. Je Fähigkeit kommen eine gesprochene Variante und eine beschreibende `*...*`-Geste pro Sprache hinzu.
- Drei charakteristische Volk-Ambient-Pools: Zwerge, Nachtelfen, Untote. Je Volk eine neue gesprochene Variante und ein `*...*`-Emote pro Sprache.
- Insgesamt 16 neue Originalzeilen pro Sprache beziehungsweise 48 über die drei Sprachfassungen.
- Keine neuen Event-Listener, keine automatischen Buff-Danksagungen, keine geschützten WoW-UI-Funktionen. Die bestehende Entscheidung über `/say` und `/me` bleibt beim jeweiligen Klassen-AddOn.
- Test: `tests/test_voices_expansion_20261128.py` prüft Schlüssel, Laden, Rassen, Sprachparität und Textlängen. Vor Ingame-Veröffentlichung CI und praktische Tests ausführen.

**Versionspflege:** Die TOC ist für diese Entwicklung auf `0.1.3` gestellt. Dies ist noch kein Release; RPTextStudio und RPAddOns müssen beim späteren Merge/Update die neuen Dateien und diese Version berücksichtigen.

## MusicRP 0.1.2 und kreative Textüberarbeitung

Sechs optional abrufbare Songmotive und vier zusätzliche allgemeine Fähigkeiten-Pools mit selbst verfassten `/say`- und `/me`-Varianten in **deDE**, **enUS**, **frFR**. Songtitel sind nur interne Inspirations-Metadaten, keine reproduzierten Lyrics. Persönliche Texte, vorhandene Rassen- und Standardpools werden nicht überschrieben.

```text
/prrp music on
/prrp music chance 15
/prrp music status
/prrp music off
```

MusicRP ist standardmäßig deaktiviert. Die bestehenden Cooldown- und Chatregeln bleiben wirksam. Die TOC enthält die neue Versionsnummer **0.1.2** sowie die Runtime-Dateien `music/CreativeVoices.lua` und `music/MusicRP.lua`. RPTextStudio erkennt neuere Versionen im Development-Kanal nach Merge auf `main`; für Stable muss ein GitHub-Release `v0.1.2` mit passender TOC veröffentlicht werden. Vor Updates lokale Textanpassungen sichern und die Vorschau prüfen.

## PriesterRP 0.1.1

## Neue manuelle RP-Aktionen (0.1.1)

6 ergänzende Textaktionen sind in DE/EN/FR verfügbar:

- `BEDSIDE_PRAYER`
- `SHRINE_VIGIL`
- `CONFESSION`
- `LAST_RITES`
- `MEDITATION`
- `SHADOW_REFLECTION`

Die vorhandenen Fähigkeiten und Völkervarianten bleiben unverändert;
die neuen Schlüssel sind ausdrücklich manuelle Rollenspielaktionen und
werden nicht automatisch durch Spielereignisse ausgelöst.

Eigenständiges WoW-Forever-Rollenspiel-AddOn für Priesterinnen und Priester. Dieses Repository wird als eigenständige Quelle für das RPAddOns-Submodul geführt.

## Installation

`PriesterRP` (dieses Repository) nach `<WoW>/Interface/AddOns/PriesterRP` kopieren. Die Datei `PriesterRP.toc` muss unmittelbar im Ordner liegen. Die Interface-Angabe `16001` richtet sich an WoW Forever; die Ingame-Lauffähigkeit bleibt zu testen. KriegerRP und die anderen Klassen bleiben unabhängig.

## Befehle

- `/prrp help` oder `/priester help`: Anleitung
- `/prrp list`, `/prrp list racial`, `/prrp list all`: 56 Schlüssel bzw. Volkstexte anzeigen
- `/prrp RENEW`, `/prrp POWER_WORD_SHIELD`, `/prrp SHADOW_WORD_PAIN`: RP-Text für Fähigkeit
- `/prrp chance 0-100`, `/prrp cooldown 0-3600`, `/prrp racial 0-100`
- `/prrp language deDE|enUS|frFR`, `/prrp channel SAY|YELL|AUTO|PARTY|RAID|INSTANCE_CHAT`
- `/prrp ambient on|off|test|status`, `/prrp ambient chance 0-100`, `/prrp ambient combat on|off`, `/prrp ambient interval MIN MAX`

Die RP-Kommandos **wirken keine echten Zauber**. Für Makros `/cast <Zaubername>` und anschließend `/prrp <SCHLUESSEL>` verwenden. Texte bestätigen niemals den tatsächlichen Erfolg eines Casts. `LIGHTWELL_RENEW` ist kein direkt wirkbarer Priesterzauber, sondern ein gesonderter RP-Schlüssel.

## Sicherheit und Laufzeit

- Priester-Only: `UnitClass("player") == "PRIEST"`; Klassenwechsel/RP aus anderem AddOn beeinflussen sich nicht.
- Freundliche Ziele werden ausschließlich bei expliziten Heil-/Schutzschlüsseln eingesetzt; Gegner ausschließlich bei gerichteten Angriffen.
- Gesprochene Texte gehen über den gewählten Chatkanal; mit `*...*` markierte Handlungen ausschließlich als `/me`.
- Chatnachrichten sind auf 255 Bytes begrenzt und dürfen keine Zeilenumbrüche oder Chat-Markup enthalten.
- Während der Ambient-Timer läuft, wird **kein Chat** versendet. Er markiert nur einen möglichen Ambient-Text zur nächsten bewussten RP-Aktion.
- Neue Charaktere erhalten 30 % Textchance, 20 s Cooldown, 40 % Volkstexte und Ambient-Intervall 180–420 s. Bestehende gespeicherte Einstellungen bleiben erhalten.
- Kein externes AddOn zwingend notwendig. RPChatMod wird lediglich optional für Volkssprachen benutzt.

## Fähigkeiten

Die `locales/Init.lua` führt die 56 Keys aus Disziplin, Heilig und Schatten einschließlich klassenspezifischer Talente und Volksfähigkeiten. Die Einträge wurden mit dem Forever-Zauberbuch (Build 1.60.1.70790) abgeglichen: <https://foreverchanges.pro/spellbook/priest> . Die Verfügbarkeit eines bestimmten Talents oder Volkszaubers ist charakterabhängig. Texte bilden keine Cast-Erkennung.

## Entwicklung

`python -m unittest discover -s tests -p "test_*.py" -v` und `lua tests/test_runtime.lua` (Lua 5.1 oder 5.4). Ein manueller WoW-Clienttest der Slash-Befehle, Chat-Ausgabe, Ambient und SavedVariables ist erforderlich.

## Lizenz

Lua-Code und Tests MPL-2.0 (`LICENSE-CODE`); kreative RP-Texte CC BY-SA 4.0 (`LICENSE-TEXTS`). Siehe `LICENSING.md` und `NOTICE`.

## Repository-Einbindung

Dieses Repository liegt als eigenständiges Git-Submodul unter `RPAddOns/addons/PriesterRP`. Zum Abrufen aus dem Sammelprojekt: `git submodule update --init --recursive`. Das eigenständige Repository enthält ausschließlich die Quellen von PriesterRP.
