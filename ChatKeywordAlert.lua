local addon = CreateFrame("Frame")

-- =========================
-- НАСТРОЙКИ
-- =========================
local KEYWORDS = {
    "wtb",
    "wts",
    "lfm",
    "boost",
}

local SOUND_ID = 8959 -- стандартный "ping" звук

-- =========================
-- УТИЛИТЫ
-- =========================
local function ContainsKeyword(msg)
    msg = msg:lower()
    for _, word in ipairs(KEYWORDS) do
        if msg:find(word) then
            return true
        end
    end
end

-- =========================
-- ОБРАБОТКА ЧАТА
-- =========================
addon:RegisterEvent("CHAT_MSG_CHANNEL")
addon:RegisterEvent("CHAT_MSG_YELL")
addon:RegisterEvent("CHAT_MSG_SAY")
addon:RegisterEvent("CHAT_MSG_WHISPER")

addon:SetScript("OnEvent", function(_, _, msg)
    if ContainsKeyword(msg) then
        PlaySound(SOUND_ID, "Master")
    end
end)

-- =========================
-- КОМАНДЫ
-- =========================
SLASH_CHATKEYWORDALERT1 = "/cka"
SlashCmdList.CHATKEYWORDALERT = function(msg)
    msg = msg:lower()

    if msg == "list" then
        print("📢 Keywords:")
        for _, w in ipairs(KEYWORDS) do
            print(" -", w)
        end
        return
    end

    if msg:find("^add ") then
        local word = msg:sub(5)
        table.insert(KEYWORDS, word)
        print("✅ Added:", word)
        return
    end

    if msg:find("^del ") then
        local word = msg:sub(5)
        for i = #KEYWORDS, 1, -1 do
            if KEYWORDS[i] == word then
                table.remove(KEYWORDS, i)
                print("❌ Removed:", word)
                return
            end
        end
        print("⚠ Not found:", word)
        return
    end

    print("Commands:")
    print("/cka list")
    print("/cka add word")
    print("/cka del word")
end
