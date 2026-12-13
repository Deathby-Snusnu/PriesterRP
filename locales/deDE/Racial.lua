-- SPDX-License-Identifier: CC-BY-SA-4.0
local _, addon = ...
local voices = {
    DWARF = {
        D = { "Bei meinen Ahnen, der Glaube trägt auch ohne Helm.", "*klopft mit den Knöcheln gegen das heilige Symbol*", "*murmelt ein raues Gebet zwischen zusammengebissenen Zähnen*" },
        H = { "Der Berg steht still. Das Licht in mir nicht.", "*klopft mit den Knöcheln gegen das heilige Symbol*", "*murmelt ein raues Gebet zwischen zusammengebissenen Zähnen*" },
        S = { "Wer die Tiefe kennt, erschrickt nicht vor Schatten.", "*klopft mit den Knöcheln gegen das heilige Symbol*", "*murmelt ein raues Gebet zwischen zusammengebissenen Zähnen*" },
    },
    GNOME = {
        D = { "Ich habe das Wunder nachgemessen. Es widerspricht jeder Gleichung.", "*richtet die Brille und prüft eine leuchtende Skizze*", "*notiert verwundert eine unerklärliche Beobachtung*" },
        H = { "Ein bisschen Heilung, ein bisschen Feldforschung.", "*richtet die Brille und prüft eine leuchtende Skizze*", "*notiert verwundert eine unerklärliche Beobachtung*" },
        S = { "Selbst die Dunkelheit hat messbare Grenzen. Vermutlich.", "*richtet die Brille und prüft eine leuchtende Skizze*", "*notiert verwundert eine unerklärliche Beobachtung*" },
    },
    HUMAN = {
        D = { "Ein Eid ist nur so stark wie die Tat danach.", "*legt die Hand auf das Wappen am Herzen*", "*senkt kurz den Kopf und fasst neuen Mut*" },
        H = { "Ich bete nicht für Ruhm, sondern für die Heimkehr.", "*legt die Hand auf das Wappen am Herzen*", "*senkt kurz den Kopf und fasst neuen Mut*" },
        S = { "Wo Angst regiert, schulden wir einander Mut.", "*legt die Hand auf das Wappen am Herzen*", "*senkt kurz den Kopf und fasst neuen Mut*" },
    },
    NIGHTELF = {
        D = { "Unter Elunes Sternen ist selbst Schweigen ein Gebet.", "*zeichnet eine Mondsichel in die Luft*", "*lauscht dem Wind zwischen den Blättern*" },
        H = { "Der Mond schenkt Licht, ohne ein Wort zu verlangen.", "*zeichnet eine Mondsichel in die Luft*", "*lauscht dem Wind zwischen den Blättern*" },
        S = { "Auch ein langer Schatten wandert mit den Jahreszeiten.", "*zeichnet eine Mondsichel in die Luft*", "*lauscht dem Wind zwischen den Blättern*" },
    },
    DRAENEI = {
        D = { "Die Naaru lehrten Geduld. Sie erwähnten nicht, wie schwer sie ist.", "*berührt behutsam einen Kristall am Gewand*", "*neigt ehrfürchtig das Haupt zu einem fernen Klang*" },
        H = { "Ich habe Welten fallen sehen und dennoch Hoffnung bewahrt.", "*berührt behutsam einen Kristall am Gewand*", "*neigt ehrfürchtig das Haupt zu einem fernen Klang*" },
        S = { "Ein Schatten ist kein Ende. Er erinnert uns nur an die Richtung.", "*berührt behutsam einen Kristall am Gewand*", "*neigt ehrfürchtig das Haupt zu einem fernen Klang*" },
    },
    ORC = {
        D = { "Ehre ist nicht nur die Klinge, sondern auch die Hand, die sie senkt.", "*drückt die Faust an die Brust und grüßt die Ahnen*", "*steht schweigend und unbeugsam da*" },
        H = { "Auch Krieger brauchen jemanden, der ihre Wunden sieht.", "*drückt die Faust an die Brust und grüßt die Ahnen*", "*steht schweigend und unbeugsam da*" },
        S = { "Die Ahnen flüstern im Dunkeln und ich höre zu.", "*drückt die Faust an die Brust und grüßt die Ahnen*", "*steht schweigend und unbeugsam da*" },
    },
    TROLL = {
        D = { "Die Loa lachen selten über dieselben Dinge wie wir.", "*schüttelt einen kleinen Beutel mit Opfergaben*", "*zeichnet tanzend ein schiefes Zeichen in den Staub*" },
        H = { "Ich kenne einen Segen, aber der Loa verlangt eine Geschichte.", "*schüttelt einen kleinen Beutel mit Opfergaben*", "*zeichnet tanzend ein schiefes Zeichen in den Staub*" },
        S = { "Ein Schatten hat Zähne. Frag besser nicht, woher.", "*schüttelt einen kleinen Beutel mit Opfergaben*", "*zeichnet tanzend ein schiefes Zeichen in den Staub*" },
    },
    TAUREN = {
        D = { "Die Erdenmutter trägt auch jene, die ihren Weg verloren haben.", "*berührt ehrfürchtig die Erde mit der Handfläche*", "*atmet tief ein und lauscht den fernen Ebenen*" },
        H = { "Heilung wächst langsam, wie Gras nach dem Frost.", "*berührt ehrfürchtig die Erde mit der Handfläche*", "*atmet tief ein und lauscht den fernen Ebenen*" },
        S = { "Der Schatten einer Wolke ist kein Urteil über die Sonne.", "*berührt ehrfürchtig die Erde mit der Handfläche*", "*atmet tief ein und lauscht den fernen Ebenen*" },
    },
    UNDEAD = {
        D = { "Mein Glaube hat meinen Puls überlebt. Eine bemerkenswerte Leistung.", "*prüft ironisch, ob das eigene Herz noch schlägt*", "*richtet mit makabrem Ernst eine zerfaserte Stola*" },
        H = { "Heilen ist schwierig, wenn man anatomisch widersprüchlich ist.", "*prüft ironisch, ob das eigene Herz noch schlägt*", "*richtet mit makabrem Ernst eine zerfaserte Stola*" },
        S = { "Die Schatten sind alte Bekannte. Unangenehm gesprächig.", "*prüft ironisch, ob das eigene Herz noch schlägt*", "*richtet mit makabrem Ernst eine zerfaserte Stola*" },
    },
    BLOODELF = {
        D = { "Würde bedeutet, auch im Zweifel Haltung zu bewahren.", "*glättet sorgfältig eine Falte des prächtigen Gewands*", "*betrachtet mit kühler Aufmerksamkeit eine arkane Reflexion*" },
        H = { "Ein präziser Segen ist eine Kunstform.", "*glättet sorgfältig eine Falte des prächtigen Gewands*", "*betrachtet mit kühler Aufmerksamkeit eine arkane Reflexion*" },
        S = { "Schatten verraten gern, wer das Licht nur nachahmt.", "*glättet sorgfältig eine Falte des prächtigen Gewands*", "*betrachtet mit kühler Aufmerksamkeit eine arkane Reflexion*" },
    },
    HIGH_ELF = {
        D = { "Selbst im Exil findet das Licht einen Weg.", "*hebt ein schlichtes Amulett mit feiner Gravur*", "*verweilt einen Atemzug lang bei einer alten Erinnerung*" },
        H = { "Eine ruhige Hand heilt mehr als ein lauter Schwur.", "*hebt ein schlichtes Amulett mit feiner Gravur*", "*verweilt einen Atemzug lang bei einer alten Erinnerung*" },
        S = { "Erinnerungen werfen lange Schatten, auch nach Jahrhunderten.", "*hebt ein schlichtes Amulett mit feiner Gravur*", "*verweilt einen Atemzug lang bei einer alten Erinnerung*" },
    },
}
local pools = {}
for race, groups in pairs(voices) do
    pools[race] = {}
end
addon.localeData.deDE.racial = pools

-- Editorial expansion: fewer repeated gestures, clearer dwarven priest voice.
for _, line in ipairs({
    "Ich habe schon Stollen abgestützt, die aussichtsloser waren. Haltet durch.",
    "*legt beide Hände um das heilige Symbol und spricht leise den Namen eines Ahnen.*",
    "Ein Gebet ist kein Werkzeug. Doch manchmal hält es länger als ein eiserner Nagel.",
}) do table.insert(voices.DWARF.H, line) end
for _, line in ipairs({
    "Licht im Herzen, Staub auf den Stiefeln. So dienen wir den Lebenden.",
    "*wischt die Hände am Mantel ab und richtet das schlichte Symbol an der Brust.*",
}) do table.insert(voices.DWARF.D, line) end
for _, line in ipairs({
    "Unter den Bergen liegt tiefe Finsternis. Ich bin ihr schon einmal begegnet.",
    "*verstummt, als wäre ein fernes Hämmern tief im Fels zu hören.*",
}) do table.insert(voices.DWARF.S, line) end

-- Spell-specific racial voices; other abilities use the general ability pool.
-- These entries are deliberately target-neutral and use *...* for /me.
local specificVoices = {
    DWARF = {
        POWER_WORD_SHIELD = { "Hinter diesem Schutz steht ein Zwerg. Das ist mehr wert als bloßer Stein.", "*zieht mit dem Daumen ein leuchtendes Schutzzeichen auf die Schildkante.*", "Der nächste Schlag gehört mir, nicht Euch.", "*stellt sich fest hin und lässt einen goldenen Schimmer über den Gefährten gleiten.*" },
        RENEW = { "Eine Wunde heilt nicht schneller, nur weil man sie anschreit.", "*wechselt den Verband und murmelt dabei einen alten Segensspruch.*", "Ganz ruhig. Selbst ein Berg wächst nicht an einem Tag.", "*legt die schwielige Hand vorsichtig auf die Schulter des Verletzten.*" },
        SHADOW_WORD_PAIN = { "Unter dem Berg gibt es Dunkelheit, die keine Fackel vertreibt.", "*reibt eine schwarze Staubspur zwischen Daumen und Zeigefinger.*", "Manche Worte wiegen schwerer als Erz.", "*spricht ein einziges raues Wort, während der eigene Schatten tiefer wird.*" },
        RESURRECTION = { "Ihr habt hier noch Freunde. Die Ahnen müssen warten.", "*kniet nieder und legt das heilige Symbol neben die reglose Hand.*", "Kommt zurück. Die Geschichte ist noch nicht zu Ende erzählt.", "*spricht die Namen der Ahnen, einen nach dem anderen, in das stille Licht.*" },
    },
    GNOME = {
        POWER_WORD_SHIELD = { "Schutzfeld stabil. Dass es aus Glauben besteht, ist eine technische Einzelheit.", "*zeichnet rasch einen Kreis und misst seine Leuchtkraft mit einer winzigen Linse.*", "Keine Sorge, die Konstruktion hält. Zumindest laut meiner Rechnung.", "*tippt auf ein kleines Messgerät, während eine schimmernde Hülle entsteht.*" },
        RENEW = { "Das ist keine Sofortreparatur. Das ist sorgfältige Wartung am lebenden Objekt.", "*beobachtet konzentriert, wie das Licht die Wundränder schließt.*", "Eine kleine Dosis Hoffnung, gleichmäßig verteilt.", "*zeichnet mehrere winzige Heilzeichen wie Punkte in einem Diagramm.*" },
        SHADOW_WORD_PAIN = { "Interessant. Der Schatten reagiert sogar auf schlechte Gedanken.", "*schreibt hastig ein Warnzeichen auf den Rand der Notizen.*", "Ich sollte diese Formel nicht laut vor dem Frühstück testen.", "*richtet die Brille und lässt ein dunkles Flimmern von der Fingerspitze gleiten.*" },
        RESURRECTION = { "Ein Neustart ist möglich. Diesmal bitte ohne unerwartetes Herunterfahren.", "*legt zwei Finger an die Stirn des Gefallenen und zählt leise mit.*", "Zurück ins Leben. Ich kann die Methode später erklären.", "*hält den Atem an, als der erste Lichtfunke die Stille durchbricht.*" },
    },
    UNDEAD = {
        POWER_WORD_SHIELD = { "Ich habe keinen Herzschlag mehr. Trotzdem schütze ich die Euren.", "*zieht mit knochigen Fingern einen hellen Kreis vor den Gefährten.*", "Das Licht und ich haben eine komplizierte Beziehung. Es hilft trotzdem.", "*betrachtet die goldene Schutzhaut mit einem trockenen Lächeln.*" },
        RENEW = { "Die Lebenden heilen so bereitwillig. Faszinierend.", "*legt zwei kühle Finger an die Wunde und beobachtet die Regeneration.*", "Behaltet Euren Puls. Er steht Euch ausgezeichnet.", "*zieht die ausgefranste Stola zurecht und spricht einen überraschend sanften Segen.*" },
        SHADOW_WORD_PAIN = { "Der Schatten kennt meinen Namen. Ich habe ihm Euren beigebracht.", "*öffnet die Hand, aus der ein dunkler Faden in die Luft steigt.*", "Ihr nennt es einen Fluch. Ich nenne es alte Bekanntschaft.", "*lauscht einen Moment einer Stimme, die sonst niemand hört.*" },
        RESURRECTION = { "Zurückkommen ist möglich. Glaubt mir, ich spreche aus Erfahrung.", "*kniet neben dem Gefallenen und sieht einen Moment auf die eigenen Hände.*", "Diesmal könnt Ihr Euch das Grab ersparen.", "*richtet das heilige Symbol auf und lässt warmes Licht über die Stille fallen.*" },
    },
    NIGHTELF = {
        POWER_WORD_SHIELD = { "Unter Elunes Blick bleibt Ihr nicht ungeschützt.", "*zeichnet eine feine Mondsichel vor den Gefährten.*", "Selbst die Nacht hat Orte, an denen man sicher ruht.", "*lässt silbernes Licht wie einen Schleier über der Rüstung liegen.*" },
        RENEW = { "Heilung wächst still, wie neue Triebe nach dem Regen.", "*legt die Fingerspitzen auf die Wunde, während ein sanftes Mondlicht aufscheint.*", "Nehmt Euch Zeit. Auch der Wald heilt nicht über Nacht.", "*atmet langsam aus und folgt mit dem Blick einem schimmernden Blatt.*" },
        SHADOW_WORD_PAIN = { "Die Nacht birgt Schutz. Doch sie kann auch strafen.", "*lässt den Schatten unter den Füßen des Feindes aufsteigen.*", "Elunes Licht macht mich nicht blind für die Dunkelheit.", "*senkt den Blick, während eine schmale dunkle Rune erglimmt.*" },
        RESURRECTION = { "Die Sterne sollen Euch noch viele Nächte begleiten.", "*kniet nieder und legt eine Hand behutsam über das reglose Herz.*", "Kehrt zurück. Der Wald hat Euren Namen nicht vergessen.", "*zieht eine leuchtende Mondsichel über dem Gefallenen nach.*" },
    },
    TROLL = {
        POWER_WORD_SHIELD = { "Die Loa passen auf. Ich helf ein bisschen nach.", "*schüttelt einen kleinen Beutel mit Opfergaben und zieht ein Schutzzeichen.*", "He, solange mein Segen hält, kriegt Euch keiner so leicht!", "*klopft zweimal gegen das Amulett, als prüfe er seinen Sitz.*" },
        RENEW = { "Ruhig, Freund. Die Loa mögen keine hastige Arbeit.", "*reibt Kräuter zwischen den Fingern und spricht einen leisen Segen.*", "Der Körper weiß, wie er heilt. Man muss ihn nur erinnern.", "*legt die Hand auf den Verband und wartet auf den warmen Schimmer.*" },
        SHADOW_WORD_PAIN = { "Euer Schatten hat mich was gefragt. Die Antwort wird Euch nicht gefallen.", "*zeichnet ein krummes Zeichen in den Staub und lacht leise.*", "Manche Loa flüstern. Andere beißen.", "*dreht ein kleines Amulett um, bis seine dunkle Seite nach vorn zeigt.*" },
        RESURRECTION = { "He, aufstehen! Dein Loa hat dich noch nicht gerufen.", "*klopft behutsam auf den Boden neben dem Gefallenen und wartet.*", "Die Geister können noch ein Weilchen ohne Euch feiern.", "*hebt ein schlichtes Amulett, während warmes Licht auf den Körper fällt.*" },
    },
    DRAENEI = {
        POWER_WORD_SHIELD = { "Die Naaru erinnern uns daran, dass Schutz auch ein Versprechen ist.", "*berührt einen Kristall, dessen Licht sich um den Gefährten legt.*", "So viele Welten haben wir verloren. Euch gebe ich nicht auf.", "*richtet die Handfläche auf den Gefährten und lässt einen klaren Schein aufsteigen.*" },
        RENEW = { "Was zerbrochen ist, kann manchmal langsam wieder ganz werden.", "*lässt ein sanftes Licht durch die Finger über die Wunde gleiten.*", "Hoffnung ist kein Wunder auf Befehl. Sie braucht Pflege.", "*kniet neben dem Verletzten und spricht ein ruhiges Gebet.*" },
        SHADOW_WORD_PAIN = { "Ich habe große Finsternis gesehen. Ich weiß, wohin ein Flüstern führen kann.", "*hält den Kristall fest, während ein dunkler Faden über die Hand zieht.*", "Unterschätzt den Schatten nicht. Ich habe seinen Preis erlebt.", "*senkt die Stimme, bis nur noch ein kaum hörbares Wort bleibt.*" },
        RESURRECTION = { "Eine weitere Heimkehr ist möglich. Hört auf meine Stimme.", "*fasst den Kristall mit beiden Händen und kniet am Gefallenen nieder.*", "Wir haben genug Abschiede erlebt. Nicht diesen.", "*lässt das Licht langsam über den stillen Körper wandern.*" },
    },
    HUMAN = {
        POWER_WORD_SHIELD = { "Ein Eid schützt niemanden, wenn wir nicht danach handeln.", "*zeichnet mit geübter Hand ein klares Schutzsiegel vor dem Gefährten.*", "Solange ich stehe, sollt Ihr nicht allein stehen.", "*legt die Hand an das Wappen und ruft ein warmes Leuchten hervor.*" },
        RENEW = { "Ein Schritt nach dem anderen. Wir bringen Euch wieder auf die Beine.", "*prüft den Verband und lässt einen gleichmäßigen Lichtschein darüber gleiten.*", "Heilung verlangt Geduld, selbst mitten in der Schlacht.", "*spricht ein kurzes Gebet und zieht die Hand behutsam zurück.*" },
        SHADOW_WORD_PAIN = { "Ein Wort kann verletzen. Dieses hier habe ich wohlüberlegt gewählt.", "*senkt die Stimme und zieht eine schmale dunkle Linie in die Luft.*", "Ich kenne die Gefahr dieses Pfades. Ich gehe ihn nicht leichtfertig.", "*schließt kurz die Augen, bevor der Schatten aufsteigt.*" },
        RESURRECTION = { "Ihr habt ein Versprechen gegeben. Kommt zurück und löst es ein.", "*kniet nieder und legt das heilige Symbol neben die ruhende Hand.*", "Die Heimkehr ist noch möglich. Hört meine Stimme.", "*spricht den Namen des Gefallenen in ein sanftes Licht hinein.*" },
    },
    ORC = {
        POWER_WORD_SHIELD = { "Schützt den, der neben Euch kämpft. Das ist die Pflicht des Clans.", "*schlägt die Faust an die Brust und legt einen leuchtenden Schutz um den Verbündeten.*", "Dieser Schutz ist stärker als eine Prahlerei. Verlasst Euch darauf.", "*stemmt die Füße in den Boden und hält die schützende Hand erhoben.*" },
        RENEW = { "Auch die Stärksten brauchen Ruhe, um wieder zu kämpfen.", "*bindet eine Wunde mit ruhigen, kräftigen Händen und ruft heilendes Licht.*", "Tragt die Narbe mit Ehre. Aber lasst sie erst heilen.", "*nickt dem Verwundeten zu und hält eine Hand über den Verband.*" },
        SHADOW_WORD_PAIN = { "Die Ahnen kennen Worte, vor denen selbst Krieger schweigen.", "*neigt den Kopf und lässt einen dunklen Klang aus der Kehle steigen.*", "Ich rufe die Schatten nicht zum Vergnügen.", "*öffnet die Faust, während ein schmaler Schattenstreifen hervortritt.*" },
        RESURRECTION = { "Der Clan zählt Euch noch zu den Seinen. Kehrt zurück.", "*kniet neben dem Gefallenen und berührt respektvoll dessen Stirn.*", "Euer Platz am Feuer ist noch frei. Nehmt ihn wieder ein.", "*spricht einen Namen zu den Ahnen und wartet im warmen Licht.*" },
    },
    TAUREN = {
        POWER_WORD_SHIELD = { "Die Erdenmutter trägt Euch. Ich halte nur den Sturm fern.", "*legt eine Hand an die Erde und hebt die andere zum Schutz des Gefährten.*", "Wurzeln halten fest, wenn die Winde toben.", "*zeichnet mit ruhiger Geste einen hellen Kreis über dem Boden.*" },
        RENEW = { "Gras wächst nach dem Frost. Auch Eure Kraft wird zurückkehren.", "*berührt die Wunde sanft und atmet im Rhythmus eines stillen Gebets.*", "Die Heilung eilt nicht. Sie findet dennoch ihren Weg.", "*hält die Handfläche offen, bis ein milder Schein entsteht.*" },
        SHADOW_WORD_PAIN = { "Selbst unter der Sonne wirft jeder Krieger einen Schatten.", "*legt den Huf fest auf die Erde, während die Dunkelheit aufsteigt.*", "Ich kenne das Gewicht stiller Worte.", "*senkt die Hörner und flüstert einen dunklen Vers.*" },
        RESURRECTION = { "Die Erdenmutter hat Euch noch nicht aus unserem Kreis gerufen.", "*kniet tief nieder und berührt mit den Fingerspitzen den Boden.*", "Steht auf. Die Ebenen warten auf Eure Schritte.", "*hebt die Hände langsam, während warmes Licht den Gefallenen umgibt.*" },
    },
    BLOODELF = {
        POWER_WORD_SHIELD = { "Eine makellose Barriere. Der Unterschied liegt in der Ausführung.", "*zieht eine schlanke, goldene Rune mit vollkommener Präzision.*", "Eleganz schützt nicht von allein. Dieser Zauber schon.", "*glättet den Ärmel, während sich ein leuchtender Schutz schließt.*" },
        RENEW = { "Heilung ist auch eine Kunst der richtigen Dosierung.", "*führt zwei Finger in einem ruhigen Bogen über die Wunde.*", "Der Glanz kehrt zurück. Und mit ihm Eure Stärke.", "*betrachtet aufmerksam, wie feines Licht die Verletzung schließt.*" },
        SHADOW_WORD_PAIN = { "Der Schatten verrät jede Unachtsamkeit. Meinen Fehler findet Ihr nicht.", "*ordnet eine dunkle Rune mit kaum sichtbarer Fingerbewegung.*", "Macht verlangt Disziplin. Auch die finstere.", "*lässt einen dünnen Schattenfaden zwischen zwei Fingern kreisen.*" },
        RESURRECTION = { "Die Welt ist noch nicht bereit, auf Euch zu verzichten.", "*legt ein fein graviertes Amulett an die Brust des Gefallenen.*", "Kehrt zurück. Ein solches Leben darf nicht unvollendet bleiben.", "*schließt die Augen und hält die Hände unbewegt im goldenen Schein.*" },
    },
    HIGH_ELF = {
        POWER_WORD_SHIELD = { "Dieser Schutz trägt die Geduld vieler vergangener Winter.", "*berührt ein schlichtes Amulett und lässt silbriges Licht aufsteigen.*", "Manche Versprechen überdauern Königreiche. Dieses gilt Euch.", "*zeichnet ein altes Zeichen mit ruhiger, sicherer Hand.*" },
        RENEW = { "Ein langer Weg lehrt Geduld. Auch beim Heilen.", "*lässt einen schmalen Lichtstrom über den Verband fließen.*", "Nicht jede Narbe muss verschwinden, damit Hoffnung bleibt.", "*hält die Finger still über der Verletzung und lauscht dem Atem.*" },
        SHADOW_WORD_PAIN = { "Auch Erinnerungen werfen Schatten. Manche lassen sich lenken.", "*schließt die Hand um das Amulett, während sich Dunkelheit sammelt.*", "Ich habe gelernt, finstere Worte nicht leichtfertig auszusprechen.", "*zieht langsam eine dunkle Linie durch die Luft.*" },
        RESURRECTION = { "Nicht jedes Abschiedswort muss das letzte sein.", "*kniet nieder und hält das Amulett über das reglose Herz.*", "Kommt zurück. Es gibt noch Lieder, die Ihr nicht gehört habt.", "*spricht ein altes Gebet, während silbriges Licht den Gefallenen berührt.*" },
    },
}
for race, spells in pairs(specificVoices) do
    local abilities = pools[race]
    if abilities then
        for key, variants in pairs(spells) do
            if addon.spellGroups[key] then
                abilities[key] = variants
            end
        end
    end
end

-- Preserve school motifs as ambient material instead of broadcasting the same
-- phrases through every ability of a school.
addon.localeData.deDE.schoolVoices = voices

-- Individual racial treatments for three additional representative abilities.
local individual = {
    DWARF = {
        INNER_FOCUS = {"Der Verstand braucht einen festen Stand. Wie ein Amboss.", "*legt einen glatt geschliffenen Stein in die Hand und zählt ruhige Atemzüge.*"},
        HEAL = {"Ein gebrochener Stollen braucht Stützen, ein erschöpftes Herz braucht Zeit.", "*lässt warmes Licht durch die rauen Handflächen sickern.*"},
        MIND_BLAST = {"Die tiefste Grube ist die, die man sich selber gräbt.", "*dreht einen dunklen Erzsplitter zwischen den Fingern, bis ein Schatten aufsteigt.*"},
    },
    GNOME = {
        INNER_FOCUS = {"Gedankengang stabilisiert. Ablenkungen werden separat protokolliert.", "*schiebt die Brille zurecht und lässt ein winziges Lichtzeichen in gleichmäßigem Takt pulsieren.*"},
        HEAL = {"Heilung ist keine Reparatur. Diesen Unterschied habe ich mir notiert.", "*beobachtet den gleichmäßigen Lichtstrom durch eine kleine Vergrößerungslinse.*"},
        MIND_BLAST = {"Die Hypothese über das Unterbewusstsein war wohl etwas optimistisch.", "*verfolgt ein dunkles Flimmern und hält mitten in einer Notiz inne.*"},
    },
    HUMAN = {
        INNER_FOCUS = {"Die Glocken mögen läuten. Meine Aufmerksamkeit bleibt hier.", "*legt das Gebetbuch beiseite und sammelt schweigend die Gedanken.*"},
        HEAL = {"Ein offenes Ohr ist manchmal der Anfang einer Heilung.", "*zieht einen Stuhl näher und lässt einen ruhigen Lichtschein aufsteigen.*"},
        MIND_BLAST = {"Hinter jeder verschlossenen Tür kann ein alter Zweifel wohnen.", "*senkt das Gebetbuch und lässt eine dunkle Rune über dem Einband schweben.*"},
    },
    NIGHTELF = {
        INNER_FOCUS = {"Elunes Mond wandert auch durch eine wolkenverhangene Nacht.", "*folgt mit den Fingerspitzen einer gedachten Mondbahn und hält den Atem ruhig.*"},
        HEAL = {"Möge der Mond die Müdigkeit sanft von diesem Ort tragen.", "*lässt einen silbernen Lichtfaden wie Tau zwischen den Händen glitzern.*"},
        MIND_BLAST = {"Die Dämmerung kennt Gedanken, die der Mittag nie zu hören bekommt.", "*verfolgt die schmale Grenze zwischen Mondlicht und Schatten mit dem Blick.*"},
    },
    DRAENEI = {
        INNER_FOCUS = {"Die lange Reise lehrte mich, einen Augenblick ganz bewusst zu leben.", "*hält einen klaren Kristall still, bis die Lichtreflexe zur Ruhe kommen.*"},
        HEAL = {"Auch fern der Heimat können wir einander Geborgenheit schenken.", "*lässt einen goldenen Lichtbogen aus einem Kristall über die Hände wandern.*"},
        MIND_BLAST = {"Der Schatten erinnert mich an verlorene Welten, nicht an verlorene Hoffnung.", "*betrachtet eine dunkle Reflexion im Kristall und zieht die Hand langsam zurück.*"},
    },
    ORC = {
        INNER_FOCUS = {"Meine Gedanken gehören mir. Auch der Zorn muss warten.", "*drückt die Faust gegen die Brust und zählt schweigend die Herzschläge.*"},
        HEAL = {"Die Sippe braucht nicht nur Stärke, sondern auch heilende Hände.", "*hält die Hände über das warme Licht und neigt ehrfürchtig den Kopf.*"},
        MIND_BLAST = {"Nicht jeder Ruf aus der Dunkelheit verdient eine Antwort.", "*fasst das Ahnenamulett fest, während dunkle Funken um die Finger kreisen.*"},
    },
    TROLL = {
        INNER_FOCUS = {"Eine Pause im Takt gehört genauso zur Musik wie der Trommelschlag.", "*hält eine geschnitzte Perle zwischen zwei Fingern und wartet auf den nächsten Atemzug.*"},
        HEAL = {"Die Loa mögen lächeln, wenn wieder jemand auf die Beine kommt.", "*wiegt die Hände in einem sanften Rhythmus, während warmes Licht aufsteigt.*"},
        MIND_BLAST = {"Manche Geschichten erzählt man besser erst nach Sonnenaufgang.", "*dreht eine dunkle Perle und lauscht einem leisen, unregelmäßigen Echo.*"},
    },
    TAUREN = {
        INNER_FOCUS = {"Die Ebene muss nicht schweigen, damit ich meine Gedanken höre.", "*setzt die Hufe ruhig auf und atmet im gleichmäßigen Takt der Brust.*"},
        HEAL = {"Die Wärme der Sonne gehört nicht nur den Starken.", "*öffnet die breiten Hände und lässt einen sanften Sonnenschimmer aufsteigen.*"},
        MIND_BLAST = {"Ein Gedanke kann sich verirren wie ein Kalb im Nebel.", "*beobachtet einen dunklen Faden, der sich wie Nebel über die Hand legt.*"},
    },
    UNDEAD = {
        INNER_FOCUS = {"Meine Konzentration ist ausgezeichnet. Wenigstens stört kein Herzklopfen.", "*ordnet die ausgefranste Stola und hält die knochigen Finger reglos.*"},
        HEAL = {"Lebende Körper sind erstaunlich reparaturfreudig. Das ist erfreulich.", "*hält die kühlen Hände in einen warmen Lichtschein und hebt eine Braue.*"},
        MIND_BLAST = {"Ich kenne unangenehme Gedanken. Manche wohnen sogar mietfrei bei mir.", "*verfolgt mit trockenem Lächeln einen Schatten, der über die Fingerknöchel kriecht.*"},
    },
    BLOODELF = {
        INNER_FOCUS = {"Präzision beginnt nicht bei der Geste, sondern bei der Absicht.", "*richtet drei schwebende Lichtpunkte in vollkommener Linie aus.*"},
        HEAL = {"Auch ein feiner Lichtfaden kann eine schwere Last tragen.", "*führt einen goldenen Lichtfaden in einem sorgfältig bemessenen Bogen.*"},
        MIND_BLAST = {"Die Finsternis ist kein Schmuckstück. Man sollte sie nicht aus Eitelkeit tragen.", "*ordnet eine schmale dunkle Rune und betrachtet ihre unruhigen Ränder.*"},
    },
    HIGH_ELF = {
        INNER_FOCUS = {"Jahrhunderte ändern nichts an der Notwendigkeit eines klaren Gedankens.", "*hält das schlichte Amulett ruhig und verfolgt einen gleichmäßigen Lichtpuls.*"},
        HEAL = {"Wir können verlorene Jahre nicht zurückgeben, wohl aber einen neuen Morgen.", "*lässt einen hellen Schimmer an der Gravur des alten Amuletts entlangwandern.*"},
        MIND_BLAST = {"Nicht jede Erinnerung sollte in der Dunkelheit wieder aufgesucht werden.", "*schließt die Hand um das Amulett, bis ein dunkles Echo langsam verhallt.*"},
    },
}
for race, spells in pairs(individual) do
    for key, lines in pairs(spells) do pools[race][key] = lines end
end
