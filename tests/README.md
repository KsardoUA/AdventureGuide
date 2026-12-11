# Running the tests

Install PUC Lua 5.1. On Windows, open an [MSYS2 UCRT64 terminal](https://www.msys2.org/) and install the [Lua 5.1 package](https://packages.msys2.org/packages/mingw-w64-ucrt-x86_64-lua51).

```sh
pacman -S mingw-w64-ucrt-x86_64-lua51
lua5.1 -v
```

On Ubuntu 24.04, run `sudo apt-get update` followed by `sudo apt-get install -y --no-install-recommends lua5.1`.

Run from the repository root.

```sh
lua5.1 tests/run.lua
```

From PowerShell with a default MSYS2 installation, run `& 'C:/msys64/ucrt64/bin/lua5.1.exe' tests/run.lua`. Adjust the executable path if MSYS2 is installed elsewhere. Append `--reverse` to run the scenarios in reverse order.

The runner compiles the Lua files listed in `AdventureGuide.toc` and checks selected load-order dependencies for Core, Locale, the four current Russian locale files, Search, Wishlist, and LootFilter. It then runs the named scenarios in isolated environments. TOC checks cover compilation and the listed dependencies. Full add-on initialization requires the game client. The runner exits with status 1 if any check fails. The suite needs no network access or game client after installation.

## Adding a scenario

Add a named function to `tests/cases.lua`. Create a fresh environment and fixture tables inside the function. Load production modules through `newEnvironment` in TOC order and assert on their public results.

```lua
scenario("Locale keeps unregistered source text", function()
    local env = newEnvironment("ruRU", {})
    assert(env.AdventureGuide.Locale.Text("Unregistered") == "Unregistered")
end)
```

Where a scenario needs a game API, define the specific function on its environment and give it deterministic inputs and outputs. Unexpected globals raise errors. Tests cover the stated Lua behavior outside the game.

## Installation ZIP

Stage the existing add-on files under a single `AdventureGuide/` directory and ZIP that directory. Preserve the TOC, runtime files, data, assets, and third-party notices. Exclude `tests/`, `.github/`, local working documents `AUDIT.md` and `SPEC.md`, and Git metadata. Check the archive listing against the contents of the current installation ZIP before publishing.
