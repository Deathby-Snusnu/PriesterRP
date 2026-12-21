-- SPDX-License-Identifier: MPL-2.0
local _, addon = ...

-- A missing/invalid setting keeps the historical personal-first behavior.
function addon.GetPersonalTextChance()
    local chance = type(addon.db) == "table" and addon.db.personalTextChance
    if type(chance) ~= "number" or chance ~= chance or chance < 0 or chance > 100
        or chance ~= math.floor(chance) then return 100 end
    return chance
end

-- Selection only: never send chat, bypass a gate or change a pool.
-- In mixed mode, an unavailable preferred source falls back to the other.
function addon.SelectPersonalOrStandard(personal, standard)
    local chance = addon.GetPersonalTextChance()
    if chance == 0 then return standard() end
    if chance == 100 or math.random(100) <= chance then
        local line = personal()
        if line then return line end
        return standard()
    end
    local line = standard()
    if line then return line end
    return personal()
end

-- Multiword command leaves existing custom PERSONAL keys callable.
function addon.HandlePersonalChanceCommand(command, argument, slash)
    if command ~= "personal" then return false end
    local op, value = (argument or ""):match("^%s*(%S*)%s*(.-)%s*$")
    if op:lower() ~= "chance" then return false end
    if type(addon.db) ~= "table" then return true end
    local L = addon.Console.L
    if value ~= "" then
        local chance = tonumber(value)
        if not chance or chance ~= chance or chance < 0 or chance > 100
            or chance ~= math.floor(chance) then
            addon.Notify(L("Benutzung: ", "Usage: ", "Utilisation : ") .. slash .. " personal chance 0-100", "error")
            return true
        end
        addon.db.personalTextChance = chance
    end
    addon.Notify(string.format(L("Persönliche Textpriorität: %d%%", "Personal text priority: %d%%",
        "Priorité des textes personnels : %d%%"), addon.GetPersonalTextChance()))
    return true
end


local manualFriendly = { BEDSIDE_PRAYER=true, CONFESSION=true, LAST_RITES=true }
local function targetName(key)
    local mode = manualFriendly[key] and "F" or addon.spellTargets[key]
    if not mode or type(UnitExists) ~= "function" or not UnitExists("target") or
        type(UnitName) ~= "function" then return nil end
    if mode == "A" then
        if type(UnitCanAttack) ~= "function" or not UnitCanAttack("player", "target") then return nil end
    elseif mode == "F" then
        if type(UnitCanAssist) ~= "function" or not UnitCanAssist("player", "target") then return nil end
    elseif mode == "B" then
        local friendly = type(UnitCanAssist) == "function" and UnitCanAssist("player", "target")
        local hostile = type(UnitCanAttack) == "function" and UnitCanAttack("player", "target")
        if not friendly and not hostile then return nil end
    else return nil end
    if type(UnitIsUnit) == "function" and UnitIsUnit("target", "player") then return nil end
    local name = UnitName("target")
    if type(issecretvalue) == "function" and issecretvalue(name) then return nil end
    if type(name) ~= "string" or name == "" then return nil end
    if type(UnitIsUnit) ~= "function" then
        local player = UnitName("player")
        if type(issecretvalue) == "function" and issecretvalue(player) then return nil end
        if name == player then return nil end
    end
    return name
end
local function choose(pool)
    if type(pool) ~= "table" or #pool == 0 then return nil end
    return pool[math.random(#pool)]
end
function addon.BuildText(key)
    if type(key) ~= "string" then return nil end
    local lang = addon.db and addon.db.outputLanguage or "deDE"
    if not addon.availableLocales[lang] then lang = "deDE" end
    local localized = addon.localeData[lang] or addon.localeData.deDE
    local entry = (localized.texts and localized.texts[key]) or
        (addon.localeData.deDE.texts and addon.localeData.deDE.texts[key])
    local target = targetName(key)
    local function personalText()
        local personal = addon.GetPersonalText(key, target)
        if personal then return personal end
    end
    local function standardText()
        if not entry then return nil end
        local music = addon.ChooseMusicText and addon.ChooseMusicText(key)
        if music then return music end
        local pool = target and entry.ziel or entry.gruppe
        if type(pool) ~= "table" or #pool == 0 then pool = entry.gruppe end
        local _, race = UnitRace("player")
        local racial = localized.racial or addon.localeData.deDE.racial
        local raceEntries = racial and racial[addon.NormalizeRace(race)]
        local racePool = raceEntries and raceEntries[key]
        if type(racePool) == "table" and #racePool > 0
            and math.random(100) <= (addon.db.racialTextChance or 40) then
            -- Racial motifs are deliberately target-neutral.
            pool = racePool
        end
        local line = choose(pool)
        if type(line) ~= "string" then return nil end
        if not target and line:find("%s", 1, true) then
            local alternatives = {}
            for _, candidate in ipairs(entry.gruppe or {}) do
                if type(candidate) == "string" and not candidate:find("%s", 1, true) then
                    alternatives[#alternatives+1] = candidate
                end
            end
            line = choose(alternatives)
            if not line then return nil end
        end
        return (line:gsub("%%([s%%])", function(token)
            if token == "%" then return "%" end
            return target or ""
        end))
    end
    return addon.SelectPersonalOrStandard(personalText, standardText)
end
function addon.BuildAmbient()
    local function personalText()
        local personal = addon.GetLocalizedPersonalText and addon.GetLocalizedPersonalText("AMBIENT_DEFAULT")
        if personal then return personal end
    end
    local function standardText()
        local lang = addon.db and addon.db.outputLanguage or "deDE"
        if not addon.availableLocales[lang] then lang = "deDE" end
        local data = (addon.localeData[lang] or {}).ambient or addon.localeData.deDE.ambient
        if not data then return nil end
        local _, race = UnitRace("player")
        return choose(data[addon.NormalizeRace(race)] or data.NEUTRAL)
    end
    if addon.SelectPersonalOrStandard then
        return addon.SelectPersonalOrStandard(personalText, standardText)
    end
    return personalText() or standardText()
end
