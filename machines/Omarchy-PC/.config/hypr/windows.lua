-- Window rules, loaded after Omarchy's defaults.
-- https://wiki.hypr.land/Configuring/Basics/Window-Rules/
--
-- Workspace numbers here are Hyprland's global ids. Omarchy gives every
-- monitor its own block of ten, so 1-10 are DP-2's slots and 11-20 are DP-3's
-- (see ~/.local/state/omarchy/monitor-workspaces).

-- Left monitor apps
o.window("firefox", { workspace = "11" })
o.window("discord", { workspace = "11", opaque = true, force_rgbx = true })
o.window("org\\.gnome\\.Nautilus", { workspace = "12" })

-- Right monitor apps
o.window("ghostty", { workspace = "2" })
o.window("XIVLauncher\\.Core", { workspace = "1" })
o.window("ffxiv_dx11\\.exe", { workspace = "1" })
-- Games restore their own window position; without center they can land off-screen.
o.window({ initial_class = "steam_app_.*" }, { workspace = "1", center = true })
-- WoW only offers "windowed (fullscreen)", which Hyprland sees as a normal
-- window with the bar on top. Enter real fullscreen on open instead of Super+F.
-- Class is shared with Battle.net, so match the title too.
o.window({ initial_class = "^steam_app_battlenet$", initial_title = "^World of Warcraft$" },
    { workspace = "1", fullscreen = true })
o.window("starcitizen\\.exe", { workspace = "1" })
o.window("Tk", { workspace = "3 silent" })

-- Launchers
o.window({ class = "^steam_app_battlenet$", title = "^Battle\\.net$" }, { workspace = "4 silent" })
o.window({ class = "^steam_app_battlenet$", title = "^Battle\\.net Login$" }, { workspace = "4 silent" })
-- The launcher draws its own title bar; the floating-workspace bar doubles it.
o.window("rsi launcher\\.exe", { workspace = "4 silent", ["hyprbars:no_bar"] = true })
o.window("steam", { workspace = "4 silent" })
o.window("curseforge", { workspace = "4 silent" })
