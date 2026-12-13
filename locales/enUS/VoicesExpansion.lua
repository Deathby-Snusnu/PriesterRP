-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original priest spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.enUS
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.RESURRECTION.gruppe, { "The Light does not make farewell easy. Let us try once more.", "*kneels and holds both hands calmly above the fallen form.*" })
add(root.texts.RESURRECTION.ziel, { "The Light does not make farewell easy. Let us try once more.", "*kneels and holds both hands calmly above the fallen form.*" })
add(root.texts.RENEW.gruppe, { "Healing is sometimes not a storm, but a patient drop of rain.", "*draws a gentle circle of Light that lingers for a moment.*" })
add(root.texts.RENEW.ziel, { "Healing is sometimes not a storm, but a patient drop of rain.", "*draws a gentle circle of Light that lingers for a moment.*" })
add(root.texts.POWER_WORD_SHIELD.gruppe, { "For this one moment, may danger not reach you.", "*spreads both hands until a shimmering ward takes shape.*" })
add(root.texts.POWER_WORD_SHIELD.ziel, { "For this one moment, may danger not reach you.", "*spreads both hands until a shimmering ward takes shape.*" })
add(root.texts.SHADOW_WORD_PAIN.gruppe, { "Even shadows have memory. They forget no vow.", "*whispers a dark syllable whose echo presses against the Light.*" })
add(root.texts.SHADOW_WORD_PAIN.ziel, { "Even shadows have memory. They forget no vow.", "*whispers a dark syllable whose echo presses against the Light.*" })
add(root.texts.FADE.gruppe, { "Not every shadow calls for a fight. Sometimes silence will do.", "*lowers the gaze until the silhouette blends into dusk.*" })
add(root.ambient.DWARF, { "By my ancestors, a prayer lasts longer than the finest helmet.", "*places a holy symbol carefully beside a weathered stone.*" })
add(root.ambient.NIGHTELF, { "Elune does not speak louder just because we fear the dark.", "*watches the moonlight until thoughts grow quiet.*" })
add(root.ambient.UNDEAD, { "Faith has warm words. My hands, unfortunately, do not.", "*straightens a crooked candle and studies its little flame.*" })

-- More individual ability and manual scene voices; no generic school fillers.
local supplemental = {
    INNER_FOCUS = {"One calm thought is worth more than a hundred good intentions today.", "*briefly closes the eyes until the last spark stands steady between the hands.*"},
    POWER_WORD_FORTITUDE = {"Courage does not mean never trembling.", "*traces a bright sign at heart level and holds it for a moment.*"},
    INNER_FIRE = {"Let the flame warm me, not consume my patience.", "*draws a warm glow close around the body.*"},
    DIVINE_SPIRIT = {"A clear question is sometimes worth more than a solemn answer.", "*lets three bright points hover in steady rhythm above the fingers.*"},
    POWER_INFUSION = {"Power is borrowed. Will determines what becomes of it.", "*guides a concentrated stream of light forward with both hands.*"},
    PENANCE = {"Three breaths. Enough time to reconsider a decision.", "*lets three measured pulses of light flare in succession.*"},
    LEVITATE = {"Gravity appears to have approved my application.", "*regards the small gap between the soles and the ground with a surprised smile.*"},
    LESSER_HEAL = {"Even a small miracle deserves a steady hand.", "*gathers a modest glow in the open hand.*"},
    HEAL = {"Not everything must be right again at once. Better is enough.", "*slowly brings the hands together as warm light fills the space between them.*"},
    FLASH_HEAL = {"We can postpone thanks. The next breath matters now.", "*opens a hand in a brief resolute flash.*"},
    GREATER_HEAL = {"Sometimes hope needs both hands and a deep breath.", "*holds both hands steady until a broad golden arc takes shape.*"},
    HOLY_NOVA = {"A little light for everyone, even those who prefer the shade.", "*spreads both arms as a bright ring travels outward.*"},
    LIGHTWELL = {"Here is a place to catch your breath. No admission fee, no mandatory sermon.", "*raises a quiet source of light and steps back.*"},
    PRAYER_OF_MENDING = {"Hope is safer when it does not depend on a single person.", "*sends a little spark of light on its journey.*"},
    MIND_BLAST = {"A single doubt can bring down a magnificent certainty.", "*gathers a dark pulse of light between the fingertips.*"},
    MIND_FLAY = {"Thoughts rarely unravel as neatly as they formed.", "*holds a narrow thread of shadow under steady tension.*"},
    PSYCHIC_SCREAM = {"Silence is in a decidedly foul mood today.", "*utters a sound whose dark echo spreads outward.*"},
    SHADOWFORM = {"Darkness is no license. My conscience stays with me.", "*studies the hand as its outlines blur into shadow.*"},
    BEDSIDE_PRAYER = {"I cannot promise everything will be well. But I can stay.", "*makes room beside the sickbed and lets a quiet moment pass.*"},
    SHRINE_VIGIL = {"A shrine does not always need words. Sometimes it only needs company.", "*sets down a small candle and watches its flame without hurry.*"},
    CONFESSION = {"You need not find beautiful words. Your own will do.", "*closes the book and gives the conversation undivided attention.*"},
    LAST_RITES = {"We preserve not only names but what they taught us.", "*lowers the sacred symbol and lets a long silent moment pass.*"},
    MEDITATION = {"A thought may come and go without my having to chase it.", "*rests both hands on the knees and releases the tension in the shoulders.*"},
    SHADOW_REFLECTION = {"Even those who study the night may welcome the morning.", "*holds one hand in shadow and the other in the light.*"},
}
for key, lines in pairs(supplemental) do
    local entry = assert(root.texts[key],key)
    add(entry.gruppe,lines)
    add(entry.ziel,lines)
end
