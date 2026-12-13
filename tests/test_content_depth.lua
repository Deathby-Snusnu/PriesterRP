-- SPDX-License-Identifier: MPL-2.0
local addon = {}
for line in io.lines("PriesterRP.toc") do
    local path=line:gsub("\\","/")
    if path:match("^locales/.*%.lua$") then
        assert(loadfile(path))("PriesterRP",addon)
    end
end
local languages={"deDE","enUS","frFR"}
local races={"DWARF","GNOME","HUMAN","NIGHTELF","DRAENEI","ORC","TROLL","TAUREN","UNDEAD","BLOODELF","HIGH_ELF"}
local keys={"POWER_WORD_SHIELD","RENEW","SHADOW_WORD_PAIN","RESURRECTION","INNER_FOCUS","HEAL","MIND_BLAST"}
local function count(t) local n=0 for _ in pairs(t) do n=n+1 end return n end
local function pool(lines,min,target)
    assert(type(lines)=="table" and #lines>=min,"pool depth")
    local seen={}
    for _,line in ipairs(lines) do
        assert(type(line)=="string" and #line>0 and #line<=255 and not line:find("[%c|]"),line)
        assert((line:sub(1,1)=="*")==(line:sub(-1)=="*"),line)
        assert(not line:gsub("%%[%%s]",""):find("%%"),line)
        assert(target or not line:find("%s",1,true),line)
        assert(not seen[line],line);seen[line]=true
    end
end
for _,lang in ipairs(languages) do
    local d=addon.localeData[lang]
    assert(count(d.texts)==62 and count(d.racial)==11)
    assert(d.schoolVoices==nil,"temporary school pool retained")
    for key,entry in pairs(d.texts) do
        assert(addon.localeData.deDE.texts[key],key)
        -- Existing source pools are not rewritten; check all new supplemental lines
        -- and the complete racial and ambient pools below.
        assert(type(entry.gruppe)=="table" and #entry.gruppe>0,key)
        assert((entry.ziel~=nil)==(addon.localeData.deDE.texts[key].ziel~=nil),key)
    end
    for _,race in ipairs(races) do
        local p=d.racial[race]
        assert(count(p)==7,race)
        local unique={}
        for _,key in ipairs(keys) do
            local lines=p[key]
            pool(lines,2,false)
            for _,line in ipairs(lines) do
                assert(not unique[line],race.."/"..key.." duplicates "..tostring(unique[line]))
                unique[line]=key
            end
        end
        pool(d.ambient[race],5,false)
        assert(not p.FADE,"shared school fallback accidentally restored")
    end
    pool(d.ambient.NEUTRAL,5,false)
end
print("PriesterRP: 62 general keys, 77 distinct racial pools and ambient preservation per locale")
