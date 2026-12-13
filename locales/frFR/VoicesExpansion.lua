-- SPDX-License-Identifier: CC-BY-SA-4.0
-- Additive, original priest spell and ambient voices; no event handlers.
local _, addon = ...
local root = addon.localeData.frFR
local function add(existing, texts)
    if type(existing) ~= "table" then return end
    for _, line in ipairs(texts) do
        local found = false
        for _, old in ipairs(existing) do if old == line then found = true; break end end
        if not found then existing[#existing + 1] = line end
    end
end
add(root.texts.RESURRECTION.gruppe, { "La Lumière n'allège pas les adieux. Essayons encore une fois.", "*s'agenouille et tient calmement les mains au-dessus du corps tombé.*" })
add(root.texts.RESURRECTION.ziel, { "La Lumière n'allège pas les adieux. Essayons encore une fois.", "*s'agenouille et tient calmement les mains au-dessus du corps tombé.*" })
add(root.texts.RENEW.gruppe, { "La guérison n'est parfois pas un orage, mais une pluie patiente.", "*dessine un doux cercle de Lumière qui persiste un instant.*" })
add(root.texts.RENEW.ziel, { "La guérison n'est parfois pas un orage, mais une pluie patiente.", "*dessine un doux cercle de Lumière qui persiste un instant.*" })
add(root.texts.POWER_WORD_SHIELD.gruppe, { "Pour cet instant, que le danger ne vous atteigne pas.", "*écarte les mains jusqu'à former une protection scintillante.*" })
add(root.texts.POWER_WORD_SHIELD.ziel, { "Pour cet instant, que le danger ne vous atteigne pas.", "*écarte les mains jusqu'à former une protection scintillante.*" })
add(root.texts.SHADOW_WORD_PAIN.gruppe, { "Même les ombres ont une mémoire. Elles n'oublient aucun serment.", "*murmure une sombre syllabe dont l'écho défie la Lumière.*" })
add(root.texts.SHADOW_WORD_PAIN.ziel, { "Même les ombres ont une mémoire. Elles n'oublient aucun serment.", "*murmure une sombre syllabe dont l'écho défie la Lumière.*" })
add(root.texts.FADE.gruppe, { "Toute ombre ne réclame pas un combat. Parfois, le silence suffit.", "*baisse les yeux jusqu'à fondre sa silhouette dans la pénombre.*" })
add(root.ambient.DWARF, { "Par mes ancêtres, une prière dure plus longtemps qu'un beau casque.", "*pose doucement son symbole sacré près d'une pierre usée.*" })
add(root.ambient.NIGHTELF, { "Élune ne parle pas plus fort simplement parce que nous avons peur.", "*observe la lune jusqu'à retrouver des pensées paisibles.*" })
add(root.ambient.UNDEAD, { "La foi a des paroles chaleureuses. Mes mains, malheureusement, non.", "*redresse une bougie de travers et contemple sa petite flamme.*" })

-- More individual ability and manual scene voices; no generic school fillers.
local supplemental = {
    INNER_FOCUS = {"Une pensée calme vaut aujourd'hui mieux que cent bonnes intentions.", "*ferme brièvement les yeux jusqu'à ce que la dernière étincelle demeure immobile entre ses mains.*"},
    POWER_WORD_FORTITUDE = {"Le courage ne signifie pas ne jamais trembler.", "*trace un signe lumineux à hauteur du cœur et le maintient un instant.*"},
    INNER_FIRE = {"Que la flamme me réchauffe sans consumer ma patience.", "*ramène une lueur chaude autour de sa silhouette.*"},
    DIVINE_SPIRIT = {"Une question claire vaut parfois mieux qu'une réponse solennelle.", "*laisse trois points lumineux flotter à intervalles réguliers au-dessus de ses doigts.*"},
    POWER_INFUSION = {"La puissance est empruntée. La volonté décide de son usage.", "*guide des deux mains un courant de lumière concentré vers l'avant.*"},
    PENANCE = {"Trois souffles. Assez de temps pour reconsidérer une décision.", "*fait jaillir successivement trois impulsions lumineuses mesurées.*"},
    LEVITATE = {"La gravité semble avoir approuvé ma demande.", "*observe avec un sourire étonné le petit espace entre ses semelles et le sol.*"},
    LESSER_HEAL = {"Même un petit miracle mérite une main calme.", "*rassemble une modeste lueur dans sa main ouverte.*"},
    HEAL = {"Tout n'a pas besoin de s'arranger aussitôt. Il suffit que cela aille mieux.", "*rapproche lentement les mains tandis qu'une lumière chaude comble l'espace entre elles.*"},
    FLASH_HEAL = {"Les remerciements attendront. Le prochain souffle compte maintenant.", "*ouvre la main dans un éclat bref et résolu.*"},
    GREATER_HEAL = {"Parfois l'espoir exige les deux mains et un souffle profond.", "*garde les deux mains immobiles jusqu'à la formation d'un large arc doré.*"},
    HOLY_NOVA = {"Un peu de lumière pour chacun, même pour ceux qui préfèrent l'ombre.", "*écarte les bras tandis qu'un anneau lumineux se propage.*"},
    LIGHTWELL = {"Voici un endroit pour reprendre souffle. Ni droit d'entrée ni sermon obligatoire.", "*fait naître une source de lumière paisible et recule d'un pas.*"},
    PRAYER_OF_MENDING = {"L'espoir est mieux gardé lorsqu'il ne repose pas sur une seule personne.", "*envoie une petite étincelle lumineuse en voyage.*"},
    MIND_BLAST = {"Un seul doute peut faire s'effondrer une magnifique certitude.", "*concentre une impulsion lumineuse sombre entre ses doigts.*"},
    MIND_FLAY = {"Les pensées se défont rarement aussi nettement qu'elles se sont formées.", "*maintient un fin fil d'ombre sous une tension régulière.*"},
    PSYCHIC_SCREAM = {"Le silence est aujourd'hui d'une humeur franchement maussade.", "*émet un son dont l'écho sombre se propage alentour.*"},
    SHADOWFORM = {"Les ténèbres ne sont pas un permis. Ma conscience reste avec moi.", "*observe sa main tandis que ses contours se fondent dans l'ombre.*"},
    BEDSIDE_PRAYER = {"Je ne peux promettre que tout ira bien. Mais je peux rester.", "*aménage une place au chevet et laisse passer un instant de silence.*"},
    SHRINE_VIGIL = {"Un sanctuaire n'a pas toujours besoin de paroles. Parfois seulement de compagnie.", "*pose une petite bougie et contemple sa flamme sans hâte.*"},
    CONFESSION = {"Vous n'avez pas à trouver de belles paroles. Les vôtres suffisent.", "*ferme le livre et accorde toute son attention à la conversation.*"},
    LAST_RITES = {"Nous conservons non seulement les noms, mais aussi ce qu'ils nous ont appris.", "*abaisse le symbole sacré et laisse passer un long instant de silence.*"},
    MEDITATION = {"Une pensée peut aller et venir sans que je doive la poursuivre.", "*pose les mains sur ses genoux et relâche la tension de ses épaules.*"},
    SHADOW_REFLECTION = {"Même qui étudie la nuit peut se réjouir du matin.", "*tient une main dans l'ombre et l'autre dans la lumière.*"},
}
for key, lines in pairs(supplemental) do
    local entry = assert(root.texts[key],key)
    add(entry.gruppe,lines)
    add(entry.ziel,lines)
end
