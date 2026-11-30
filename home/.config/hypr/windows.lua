-- Personal window rules.

-- Firefox opens on workspace 1.
o.window("firefox", { workspace = "1" })

-- Discord lives in the scratchpad special workspace (SUPER + S to toggle).
o.window("discord", { workspace = "special:scratchpad silent" })

-- Ghostty opens on workspace 2.
o.window("(ghostty|com\\.mitchellh\\.ghostty)", { workspace = "2" })
