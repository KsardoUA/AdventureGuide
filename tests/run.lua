local function main()
    assert(_VERSION == "Lua 5.1" and not jit,
        "Expected PUC Lua 5.1, got " .. (jit and jit.version or _VERSION))

    local tocPath = "AdventureGuide.toc"
    local toc, openError = io.open(tocPath, "r")
    assert(toc, openError)

    local checked, failed, lineNumber = 0, 0, 0
    local positions = {}
    for line in toc:lines() do
        lineNumber = lineNumber + 1
        local path = line:match("^%s*(.-)%s*$")
        if path:sub(1, 1) ~= "#" and path:lower():match("%.lua$") then
            path = path:gsub("\\", "/")
            positions[path] = positions[path] or lineNumber
            checked = checked + 1
            local chunk, compileError = loadfile(path)
            if not chunk then
                failed = failed + 1
                io.stderr:write(("%s:%d: %s: %s\n"):format(tocPath, lineNumber, path, compileError))
            end
        end
    end
    toc:close()
    assert(checked > 0, tocPath .. " lists no Lua files")
    print(("TOC compilation: %d passed, %d failed (%s)"):format(checked - failed, failed, _VERSION))
    if failed > 0 then return false end

    for _, dependency in ipairs({
        { "Data/Core.lua", "Locales/Locale.lua" },
        { "Locales/Locale.lua", "Locales/Imported_ruRU.lua" },
        { "Locales/Locale.lua", "Locales/ruRU.lua" },
        { "Locales/Locale.lua", "Locales/ICC_ruRU.lua" },
        { "Locales/Locale.lua", "Locales/ICC_Overview_ruRU.lua" },
        { "Locales/Locale.lua", "Search.lua" },
        { "Locales/Locale.lua", "Wishlist.lua" },
        { "Data/Core.lua", "LootFilter.lua" },
    }) do
        local before, after = dependency[1], dependency[2]
        assert(positions[before] and positions[after] and positions[before] < positions[after],
            ("%s must list %s before %s"):format(tocPath, before, after))
    end

    local cases = dofile("tests/cases.lua")
    assert(#cases > 0, "tests/cases.lua registered no scenarios")
    local first, last, step = 1, #cases, 1
    if arg[1] == "--reverse" then first, last, step = #cases, 1, -1 end
    for index = first, last, step do
        local case = cases[index]
        local ok, detail = xpcall(case[2], debug.traceback)
        if ok then
            print("PASS " .. case[1])
        else
            failed = failed + 1
            io.stderr:write("FAIL ", case[1], "\n", detail, "\n")
        end
    end
    print(("Scenarios: %d passed, %d failed"):format(#cases - failed, failed))
    return failed == 0
end

local ok, result = xpcall(main, debug.traceback)
if not ok then io.stderr:write(result, "\n") end
os.exit(ok and result and 0 or 1)
