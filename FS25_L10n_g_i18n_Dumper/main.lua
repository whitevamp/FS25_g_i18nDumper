local L10nDumper = {}

function L10nDumper:dumpL10n()
print("Starting L10n Export from Metatable...")

-- 1. Output File Setup
local filePath = getUserProfileAppPath() .. "modSettings/FS25_L10n_Dump.txt"
local file = io.open(filePath, "w")

if not file then
    print("Error: Could not open file for writing.")
    return
    end

    file:write("Key;Translation\n")

    -- 2. Access the Global Environment
    local globalEnv = getfenv(0)

    -- 3. Drill down to the hidden data
    if globalEnv.g_i18n and globalEnv.g_i18n.texts then
        local textsTable = globalEnv.g_i18n.texts
        local metatable = getmetatable(textsTable)

        if metatable and metatable.__index and type(metatable.__index) == "table" then
            local hiddenData = metatable.__index
            local count = 0

            print("Found hidden storage. Exporting...")

            -- 4. Iterate the HIDDEN table
            for key, text in pairs(hiddenData) do
                -- Clean the text: Remove newlines and semicolons to keep the CSV clean
                local cleanText = string.gsub(tostring(text), "\n", " ")
                cleanText = string.gsub(cleanText, ";", ",")

                file:write(tostring(key) .. ";" .. cleanText .. "\n")
                count = count + 1
                end

                print("SUCCESS: Exported " .. count .. " keys to " .. filePath)
                else
                    print("Error: Could not find the __index table inside the metatable.")
                    end
                    else
                        print("Error: global g_i18n.texts not found.")
                        end

                        file:close()
                        end

                        addConsoleCommand("exportl10n", "Dumps hidden l10n keys", "dumpL10n", L10nDumper)
