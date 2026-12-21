# Changelog

## Aktueller Quellstand: 0.2.7 (unveröffentlicht)

Optionale persönliche Textpriorität pro Charakter/App: `/prrp personal chance [0-100]` (ohne Zahl: Status). 100 = persönliche Pools bevorzugen und bisherige Standard-Fallbacks (voreingestellt), 0 = nur Standard, 1–99 = gewichtete Quellenwahl mit Rückfall auf die jeweils andere verfügbare Quelle. Gilt jeweils für normale RP-Texte, Ambient und innerhalb des bestehenden MusicRP-Zufallschecks. Vorhandene lokalisierte und ältere persönliche Pools bleiben unverändert; keine Migration, keine Charakternamen, kein neuer Chat-Ausgabeweg. Die Priorität ist keine zusätzliche Chat-Auslösewahrscheinlichkeit.

## Historischer Quellstand: 0.2.6 (unveröffentlicht)

Persönliche Ambient- und MusicRP-Texte verwenden weiterhin die bestehenden, charaktergebundenen `personalTextsByLocale`-Pools. Ambient: `AMBIENT_DEFAULT`. MusicRP: `MUSIC_<ZAUBERSCHLÜSSEL>` nach bestandenem bestehendem MusicRP-Aktivierungs- und Zufallscheck. Reguläre persönliche Zaubertexte behalten Vorrang; fehlende oder ungültige persönliche Sonderpools fallen auf die bisherigen Sammlungen zurück. Kein neuer automatischer Chatversand, keine Migration und keine fest verdrahteten Charakternamen.

## Historischer Quellstand: 0.2.5 (unveröffentlicht)

Charaktergebundene RP-Texte: optionales, sprachbezogenes `personalTextsByLocale` in der bestehenden `PriesterRP_CharacterDB` (deDE/enUS/frFR). Gültiger persönlicher Pool der aktuellen RP-Ausgabesprache hat Vorrang, danach vorhandener sprachunabhängiger `personalTexts`-Pool und die reguläre Textauswahl. Keine Migration oder Löschung der alten Daten; fehlende/ungültige neue Pools fallen zurück. Keine automatische Chat-Ausgabe. Editor-Verwaltung und Live-Abnahme folgen separat.

## Historischer Quellstand: 0.2.4 (unveröffentlicht)

Sprachharmonisierung (RPAddOns #30): individuelle lokale Hilfe-, Status-, Debug-, Listen- und Fehlermeldungen nach Client-Sprache DE/EN/FR, einschließlich vorhandener Warn-/Fehlerpfade. Technische Kennungen, Befehlsgrammatik und RP-Ausgabesprache bleiben unabhängig. Keine Änderung an RP-Texten, Chatversand, Zaubererkennung, Makros oder SavedVariables. Quiet Login unverändert. Automatisierte Tests; Live-Abnahme offen.

## Historischer Quellstand: 0.2.3 (unveröffentlicht)

Quiet Login: optionaler, charakterbezogener Modus über RPChatMod; nur Login-Zeilen fremder Klassen werden unterdrückt. Ohne kompatibles RPChatMod, bei unbekannter Klasse oder deaktivierter Einstellung bleibt die Meldung sichtbar. Warnungen und Fehler bleiben immer sichtbar. Keine Änderungen an RP-Texten, Chatversand oder Makros. Live-Abnahme offen.

## Historischer Quellstand: 0.2.2 (unveröffentlicht)

Einheitliche lokale Lade-, Hilfe- und Statusmeldungen (RPAddOns #30). Eine Login-Zeile mit TOC-Version (moderne/Legacy-API, sonst ?), Klassenfarbe, geladen/inaktiv und tatsächlichem Hilfebefehl. DE/EN/FR für Login und gemeinsame Status-/Debug-Texte nach Client-Sprache; RP-Ausgabesprache unabhängig. Standalone-Helfer, keine neue Abhängigkeit oder Änderung an Chatversand, RP-Texten, SavedVariables oder Makros. Ältere individuelle Diagnose-/Fehlermeldungen bleiben in ihrer bisherigen Sprache. Prüfen im Live-Client steht aus.

## Historischer Quellstand: 0.2.1 (unveröffentlicht)

- `PENANCE` und `DISPEL_MAGIC`: zulässige freundliche und feindliche Zielauflösung, zusätzlich Zielpools in DE/EN/FR. Selbst-, fehlende, neutrale und geheime Ziele bleiben namenlos.
- `POWER_INFUSION`: vier selbstverträgliche Standardvarianten in jeder Sprache; Zielpools bleiben erhalten.
- Keine Cast-, Chat-, Event- oder SavedVariables-Erweiterung. Lichtbrunnen unverändert; aktuelle Ingame-Verfügbarkeit noch zu prüfen.

## Historischer Quellstand: 0.2.0 (unveröffentlicht)

- Identische Rassen-Schulpools nicht mehr auf zahlreiche Fähigkeiten vervielfältigt; elf bestehende Volksprofile erhalten eigene Stimmen für INNER_FOCUS, HEAL und MIND_BLAST in drei Sprachen, zusätzlich zu den vier bisherigen individuellen Schlüsseln.
- 24 allgemeine Fähigkeiten und manuelle RP-Szenen mit eigenen Dialogen und Emotes in allen Sprachen ergänzt.
- Schulmotive bleiben dedupliziert für Ambient erhalten; alle anderen Fähigkeiten verwenden ihre spezifischen allgemeinen Texte. Keine Änderungen an Zielauflösung, Chat, Events oder persönlichen Daten. Ingame-Abnahme offen.

## Historischer Quellstand: 0.1.5 (unveröffentlicht)

- Version `0.1.5` entspricht der TOC.
- Gemeinsame Konsolenhilfe, Status, Debug, Sprachalias lang und lesende Abfragen. Keine Änderung der Textpools oder SavedVariables.

## Aktueller Quellstand: 0.1.4 (unveröffentlicht)

Version `0.1.4` entspricht der aktuellen TOC.

- Persönliche SavedVariables-Textpools vor MusicRP und Standardtexten, flache und strukturierte Listen, eigene manuelle Schlüssel.
- Sichere Zielersetzung, Emote- und Längenvalidierung; ungültige Zeilen fallen auf vorhandene Pools zurück.
- Geschützte Zielnamen und Selbstziele werden nicht interpoliert.
- Bestehende Daten bleiben erhalten; Regressionstests und Dokumentation ergänzt.

## Historischer Quellstand: 0.1.3

- Mehrsprachige Zauber- und Ambient-Stimmen erweitert.

## 0.1.1 (Entwicklungsstand)

- Die 56 zuvor vorhandenen Priester-Zauberschlüssel bleiben unverändert. Sechs ergänzende, ausdrücklich manuelle Rollenspielaktionen unterstützen Seelsorge, Andacht, Beistand, letzte Riten, Meditation und Schattenreflexion.
- Alle Zusatzaktionen mit eigenen deutschen, englischen und französischen Ansagen und /me-Emotes, insgesamt 62 allgemeine RP-Schlüssel.
- Sprachen- und Versionsprüfung ergänzt. Persönliche Texte und SavedVariables bleiben erhalten.

## 0.1.0 (Entwicklungsstand, 2026-11-05)

- Vollständiger Grundkatalog von 56 Priester-Zauberschlüsseln gemäß Forever-Zauberbuch (Build 1.60.1.70790).
- Eigene Klassen-RP-Texte in Deutsch, Englisch und Französisch mit /say und /me.
- Priesterstimmen je Volk, optionales RPChatMod, Cooldown, Ausgabechance und Rollenspielkanäle.
- Ambient wird durch Timer nur vorgemerkt und erst nach einer aktiven RP-Aktion ausgegeben.
- Konfiguration über /prrp sowie RPControlCenter und RPTextStudio vorbereitet.
- Eigenständiges GitHub-Repository eingerichtet; Integration in RPAddOns als Git-Submodul vorbereitet.
