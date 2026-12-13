-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original priest spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.deDE
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.RESURRECTION.gruppe, { "Das Licht kennt keinen leichten Abschied. Wir versuchen es noch einmal.", "*kniet nieder und legt beide Hände ruhig über die gefallene Gestalt.*" })
add(root.texts.RESURRECTION.ziel, { "Das Licht kennt keinen leichten Abschied. Wir versuchen es noch einmal.", "*kniet nieder und legt beide Hände ruhig über die gefallene Gestalt.*" })
add(root.texts.RENEW.gruppe, { "Heilung ist manchmal kein Sturm, sondern ein beharrlicher Tropfen.", "*zeichnet einen sanften Kreis aus Licht, der noch einen Augenblick nachglimmt.*" })
add(root.texts.RENEW.ziel, { "Heilung ist manchmal kein Sturm, sondern ein beharrlicher Tropfen.", "*zeichnet einen sanften Kreis aus Licht, der noch einen Augenblick nachglimmt.*" })
add(root.texts.POWER_WORD_SHIELD.gruppe, { "Für diesen Augenblick soll Euch die Gefahr nicht erreichen.", "*breitet die Hände aus, bis eine schimmernde Schutzschicht Form annimmt.*" })
add(root.texts.POWER_WORD_SHIELD.ziel, { "Für diesen Augenblick soll Euch die Gefahr nicht erreichen.", "*breitet die Hände aus, bis eine schimmernde Schutzschicht Form annimmt.*" })
add(root.texts.SHADOW_WORD_PAIN.gruppe, { "Auch Schatten kennen ein Gedächtnis. Sie vergessen keinen Schwur.", "*flüstert eine dunkle Silbe, deren Echo gegen das Licht drängt.*" })
add(root.texts.SHADOW_WORD_PAIN.ziel, { "Auch Schatten kennen ein Gedächtnis. Sie vergessen keinen Schwur.", "*flüstert eine dunkle Silbe, deren Echo gegen das Licht drängt.*" })
add(root.texts.FADE.gruppe, { "Nicht jeder Schatten verlangt einen Kampf. Manchmal genügt Stille.", "*senkt den Blick, bis die eigene Silhouette mit dem Halbdunkel verschmilzt.*" })
add(root.ambient.DWARF, { "Bei meinen Ahnen, ein Gebet hält länger als der schönste Helm.", "*legt das heilige Zeichen behutsam neben einen abgegriffenen Stein.*" })
add(root.ambient.NIGHTELF, { "Elune spricht nicht lauter, nur weil wir ängstlich sind.", "*beobachtet das Mondlicht, bis die Gedanken ruhiger werden.*" })
add(root.ambient.UNDEAD, { "Der Glaube hat warme Worte. Meine Hände leider nicht.", "*richtet eine schiefe Kerze auf und betrachtet die kleine Flamme.*" })

-- More individual ability and manual scene voices; no generic school fillers.
local supplemental = {
    INNER_FOCUS = {"Ein ruhiger Gedanke ist heute wertvoller als hundert gute Absichten.", "*schließt kurz die Augen, bis der letzte Lichtfunke ruhig zwischen den Händen steht.*"},
    POWER_WORD_FORTITUDE = {"Mut bedeutet nicht, niemals zu zittern.", "*zeichnet ein helles Zeichen auf Höhe des Herzens und hält es einen Augenblick fest.*"},
    INNER_FIRE = {"Die Flamme soll wärmen, nicht meine Geduld verbrennen.", "*zieht einen warmen Lichtschein eng um die eigene Gestalt.*"},
    DIVINE_SPIRIT = {"Eine klare Frage ist manchmal mehr wert als eine feierliche Antwort.", "*lässt drei helle Punkte in ruhigem Gleichmaß über den Fingern schweben.*"},
    POWER_INFUSION = {"Kraft ist geliehen. Was daraus wird, entscheidet der Wille.", "*führt einen gebündelten Lichtstrom mit beiden Händen vorwärts.*"},
    PENANCE = {"Drei Atemzüge. Genug Zeit, um eine Entscheidung zu überdenken.", "*lässt drei abgemessene Lichtimpulse nacheinander aufleuchten.*"},
    LEVITATE = {"Die Schwerkraft hat meinen Antrag offenbar bewilligt.", "*betrachtet den kleinen Abstand zwischen den Sohlen und dem Boden mit einem erstaunten Lächeln.*"},
    LESSER_HEAL = {"Auch ein kleines Wunder verdient eine ruhige Hand.", "*sammelt einen bescheidenen Lichtschein in der geöffneten Hand.*"},
    HEAL = {"Nicht alles muss sofort wieder gut sein. Es genügt, wenn es besser wird.", "*führt die Hände langsam zusammen, während warmes Licht die Zwischenräume füllt.*"},
    FLASH_HEAL = {"Den Dank verschieben wir auf später. Jetzt zählt der nächste Atemzug.", "*öffnet die Hand in einem kurzen, entschlossenen Aufleuchten.*"},
    GREATER_HEAL = {"Manchmal braucht Hoffnung beide Hände und einen langen Atem.", "*hält beide Hände still, bis sich ein breiter goldener Lichtbogen bildet.*"},
    HOLY_NOVA = {"Ein wenig Licht für jeden. Auch für jene, die lieber im Schatten stehen.", "*breitet die Arme aus, während ein heller Ring nach außen wandert.*"},
    LIGHTWELL = {"Hier ist ein Ort zum Atemholen. Kein Eintritt, keine Predigtpflicht.", "*richtet einen stillen Lichtschein auf und tritt einen Schritt zurück.*"},
    PRAYER_OF_MENDING = {"Hoffnung ist besser aufgehoben, wenn sie nicht an einem einzigen Menschen hängt.", "*lässt einen kleinen Lichtfunken auf Wanderschaft gehen.*"},
    MIND_BLAST = {"Ein einziger Zweifel kann eine prächtige Gewissheit zum Einsturz bringen.", "*bündelt einen dunklen Lichtstoß zwischen den Fingerspitzen.*"},
    MIND_FLAY = {"Gedanken lösen sich selten so sauber, wie sie entstanden sind.", "*hält einen schmalen Schattenfaden unter gleichmäßigem Zug.*"},
    PSYCHIC_SCREAM = {"Die Stille hat heute eine ausgesprochen schlechte Laune.", "*stößt einen Laut aus, dessen dunkles Echo sich ringsum ausbreitet.*"},
    SHADOWFORM = {"Die Dunkelheit ist kein Freibrief. Mein Gewissen bleibt bei mir.", "*betrachtet die eigene Hand, während ihre Konturen im Schatten verschwimmen.*"},
    BEDSIDE_PRAYER = {"Ich kann nicht versprechen, dass alles gut wird. Aber ich kann bleiben.", "*rückt einen Platz am Krankenbett zurecht und lässt einen stillen Augenblick verstreichen.*"},
    SHRINE_VIGIL = {"Ein Schrein braucht nicht immer Worte. Manchmal braucht er nur Gesellschaft.", "*stellt eine kleine Kerze auf und betrachtet die Flamme ohne Eile.*"},
    CONFESSION = {"Ihr müsst keine schönen Worte finden. Die eigenen genügen.", "*schließt das Buch und richtet die ganze Aufmerksamkeit auf das Gespräch.*"},
    LAST_RITES = {"Wir bewahren nicht nur die Namen, sondern auch das, was sie uns gelehrt haben.", "*senkt das heilige Zeichen und lässt einen langen stillen Augenblick verstreichen.*"},
    MEDITATION = {"Ein Gedanke darf kommen und gehen, ohne dass ich ihm hinterherlaufen muss.", "*legt beide Hände ruhig auf die Knie und löst die Spannung in den Schultern.*"},
    SHADOW_REFLECTION = {"Auch wer die Nacht studiert, darf sich über den Morgen freuen.", "*hält eine Hand in den Schatten und die andere in den Lichtschein.*"},
}
for key, lines in pairs(supplemental) do
    local entry = assert(root.texts[key],key)
    add(entry.gruppe,lines)
    add(entry.ziel,lines)
end
