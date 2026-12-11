local function newEnvironment(locale, modules)
    local env = {
        AdventureGuide = {},
        GetLocale = function() return locale end,
        ipairs = ipairs,
        next = next,
        pairs = pairs,
        tostring = tostring,
    }

    for name, library in pairs({ math = math, string = string, table = table }) do
        local copy = {}
        for key, value in pairs(library) do copy[key] = value end
        env[name] = copy
    end
    env._G = env
    setmetatable(env, {
        __index = function(_, name)
            if name == "AdventureGuideWishlist" then return nil end
            error("Unexpected addon global: " .. tostring(name), 2)
        end,
    })

    setfenv(assert(loadfile("Data/Core.lua")), env)()
    if locale then setfenv(assert(loadfile("Locales/Locale.lua")), env)() end
    for _, path in ipairs(modules) do
        setfenv(assert(loadfile(path)), env)()
    end
    return env
end

return newEnvironment
