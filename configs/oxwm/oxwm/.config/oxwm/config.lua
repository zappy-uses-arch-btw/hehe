---@meta
---@module 'oxwm'

local modkey = "Mod4"
local terminal = "alacritty"

-- Extracted from wallpaper (Crimson pixel trees, lantern glow & night sky)
local colors = {
    bg = "#0f0b0d",          -- Deep obsidian-charcoal bar background
    surface = "#1f1216",     -- Selected tag background
    overlay = "#2e161d",     -- Subtle divider / empty tag underline
    muted = "#7a5c64",       -- Separators (│)
    text = "#f2e6e9",        -- Crisp warm white (window title & occupied tags)
    crimson = "#dc143c",     -- Classic vibrant Crimson (#DC143C)
    scarlet = "#ff3b5c",     -- Bright punchy red for selected tag / borders
    coral = "#ff758f",       -- Soft rose-red accent for RAM block
    champagne = "#f5d0a9",   -- Warm champagne-gold accent for kernel/urgent
}

local tags = { "1", "2", "3", "4", "5", "6", "7", "8", "9" }
local bar_font = "CaskaydiaCove Nerd Font:style=Bold:size=10"

-- Blocks
local blocks = {
    oxwm.bar.block.ram({
        format = "RAM {used}/{total} GB",
        interval = 5,
        color = colors.coral,
        underline = true,
    }),
    oxwm.bar.block.static({
        text = "│",
        interval = 999999999,
        color = colors.muted,
        underline = false,
    }),
    oxwm.bar.block.shell({
        format = "{}",
        command = "uname -r",
        interval = 999999999,
        color = colors.champagne,
        underline = true,
    }),
    oxwm.bar.block.static({
        text = "│",
        interval = 999999999,
        color = colors.muted,
        underline = false,
    }),
    oxwm.bar.block.datetime({
        format = "{}",
        date_format = "%a, %b %d - %-I:%M %P",
        interval = 1,
        color = colors.scarlet,
        underline = true,
    }),
}

-- Status bar
oxwm.bar.set_font(bar_font)
oxwm.bar.set_blocks(blocks)

-- Bar Schemes: (foreground, background, underline)
oxwm.bar.set_scheme_occupied(colors.scarlet, colors.bg, colors.crimson)
oxwm.bar.set_scheme_selected(colors.text, colors.surface, colors.scarlet)
oxwm.bar.set_scheme_urgent(colors.bg, colors.scarlet, colors.champagne)

oxwm.bar.set_hide_vacant_tags(true)
oxwm.bar.set_scheme_normal(colors.coral, colors.bg, colors.overlay)

-- Core
oxwm.set_terminal(terminal)
oxwm.set_modkey(modkey)
oxwm.set_tags(tags)
oxwm.set_attach_method("aside")

-- Layouts
oxwm.set_layout_symbol("tiling", "[T]")
oxwm.set_layout_symbol("normie", "[F]")
oxwm.set_layout_symbol("tabbed", "[=]")

-- Appearance
oxwm.border.set_width(2)
oxwm.set_floating_position("center")
oxwm.gaps.set_smart(true)
oxwm.gaps.set_inner(5, 5)
oxwm.gaps.set_outer(5, 5)
oxwm.border.set_focused_color(colors.scarlet)
oxwm.border.set_unfocused_color(colors.overlay)


-- Window rules
oxwm.rule.add({ instance = "gimp", floating = true })

-- Applications and window management
oxwm.key.bind({ modkey }, "Return", oxwm.spawn_terminal())
oxwm.key.bind({ modkey }, "D", oxwm.spawn({ "sh", "-c", "rofi -show drun" }))
oxwm.key.bind({ modkey }, "Q", oxwm.client.kill())
oxwm.key.bind({ modkey, "Shift" }, "Q", oxwm.quit())
oxwm.key.bind({ modkey, "Shift" }, "R", oxwm.restart())
oxwm.key.bind({ modkey, "Shift" }, "Slash", oxwm.show_keybinds())

-- Window state and layouts
oxwm.key.bind({ modkey, "Shift" }, "F", oxwm.client.toggle_fullscreen())
oxwm.key.bind({ modkey, "Shift" }, "Space", oxwm.client.toggle_floating())
oxwm.key.bind({ modkey }, "F", oxwm.layout.set("normie"))
oxwm.key.bind({ modkey }, "C", oxwm.layout.set("tiling"))
oxwm.key.bind({ modkey }, "N", oxwm.layout.cycle())
oxwm.key.bind({ modkey }, "H", oxwm.set_master_factor(-5))
oxwm.key.bind({ modkey }, "L", oxwm.set_master_factor(5))
oxwm.key.bind({ modkey }, "I", oxwm.inc_num_master(1))
oxwm.key.bind({ modkey }, "P", oxwm.inc_num_master(-1))
oxwm.key.bind({ modkey }, "A", oxwm.toggle_gaps())
oxwm.key.bind({ modkey }, "B", oxwm.toggle_bar())

-- Focus and stack movement
oxwm.key.bind({ modkey }, "J", oxwm.client.focus_stack(1))
oxwm.key.bind({ modkey }, "K", oxwm.client.focus_stack(-1))
oxwm.key.bind({ modkey, "Shift" }, "J", oxwm.client.move_stack(1))
oxwm.key.bind({ modkey, "Shift" }, "K", oxwm.client.move_stack(-1))

-- Monitors
oxwm.key.bind({ modkey }, "Comma", oxwm.monitor.focus(-1))
oxwm.key.bind({ modkey }, "Period", oxwm.monitor.focus(1))
oxwm.key.bind({ modkey, "Shift" }, "Comma", oxwm.monitor.tag(-1))
oxwm.key.bind({ modkey, "Shift" }, "Period", oxwm.monitor.tag(1))

-- Workspaces
for i = 1, 9 do
    oxwm.key.bind({ modkey }, tostring(i), oxwm.tag.view(i - 1))
    oxwm.key.bind({ modkey, "Shift" }, tostring(i), oxwm.tag.move_to(i - 1))
    oxwm.key.bind({ modkey, "Control" }, tostring(i), oxwm.tag.toggleview(i - 1))
    oxwm.key.bind({ modkey, "Control", "Shift" }, tostring(i), oxwm.tag.toggletag(i - 1))
end

-- Power menu
oxwm.key.bind({ modkey }, "X", oxwm.spawn({ "sh", "-c", "$HOME/.local/bin/powermenu" }))

-- PipeWire volume + Dunst OSD
oxwm.key.bind({}, "XF86AudioRaiseVolume", oxwm.spawn({ "sh", "-c", "$HOME/.local/bin/vol-osd up" }))
oxwm.key.bind({}, "XF86AudioLowerVolume", oxwm.spawn({ "sh", "-c", "$HOME/.local/bin/vol-osd down" }))
oxwm.key.bind({}, "XF86AudioMute", oxwm.spawn({ "sh", "-c", "$HOME/.local/bin/vol-osd mute" }))

-- Brightness + Dunst OSD
oxwm.key.bind({}, "XF86MonBrightnessUp", oxwm.spawn({ "sh", "-c", "$HOME/.local/bin/bright-osd up" }))
oxwm.key.bind({}, "XF86MonBrightnessDown", oxwm.spawn({ "sh", "-c", "$HOME/.local/bin/bright-osd down" }))

-- Screenshots
oxwm.key.bind({}, "Print", oxwm.spawn({ "sh", "-c", 'mkdir -p "$HOME/Pictures/Screenshots" && scrot "$HOME/Pictures/Screenshots/%Y-%m-%d_%H-%M-%S.png"' }))
oxwm.key.bind({ "Shift" }, "Print", oxwm.spawn({ "sh", "-c", 'mkdir -p "$HOME/Pictures/Screenshots" && scrot -s "$HOME/Pictures/Screenshots/%Y-%m-%d_%H-%M-%S.png"' }))

-- Terminal keychord
oxwm.key.chord({
    { { modkey }, "Space" },
    { {}, "T" },
}, oxwm.spawn_terminal())

-- Startup
oxwm.autostart("feh --bg-scale ~/Pictures/Wallpapers/wallhaven-k8vz1m.png")
oxwm.autostart("picom -b")
oxwm.autostart("dunst")
