-- ============================================================================
-- WezTerm config
-- ============================================================================

-- Load the WezTerm API and make a config object to fill in.
local wezterm = require 'wezterm'
local config  = wezterm.config_builder()

-- Short name for actions, used by every key and mouse binding below.
local act     = wezterm.action


-- ============================================================================
-- Shell and window closing
-- ============================================================================

-- Start Windows PowerShell without loading the user profile (faster startup).
config.default_prog = { 'powershell', '-NoProfile' }

-- Close windows without asking "are you sure?".
config.window_close_confirmation = 'NeverPrompt'


-- ============================================================================
-- Bell
-- ============================================================================

-- No beep sound.
config.audible_bell = 'Disabled'

-- Flash the screen instead: 150 ms fade in, 150 ms fade out.
-- The flash color is set in config.colors below (visual_bell).
config.visual_bell = {
    fade_in_function     = 'EaseIn',
    fade_in_duration_ms  = 150,
    fade_out_function    = 'EaseOut',
    fade_out_duration_ms = 150,
}


-- ============================================================================
-- Window size and look
-- ============================================================================

-- Size of a new window, in character cells.
config.initial_cols = 120
config.initial_rows = 28

-- -- Only a thin border you can drag to resize; no title bar.
-- config.window_decorations = 'RESIZE'
config.window_decorations = 'INTEGRATED_BUTTONS|RESIZE'

-- -- Hide the tab bar when only one tab is open.
-- config.hide_tab_bar_if_only_one_tab = true
-- Always show the tab bar, at the top of the window.
config.hide_tab_bar_if_only_one_tab = false
config.tab_bar_at_bottom = false
-- Flat tab bar drawn in the terminal font.
config.use_fancy_tab_bar = false

-- Space between the window edge and the text, in pixels.
config.window_padding = {
    left   = 2,
    right  = 2,
    top    = 3,
    bottom = 0,
}

-- Dim panes that do not have focus, so the active one stands out.
config.inactive_pane_hsb = {
    saturation = 0.8,
    brightness = 0.6,
}

-- How many lines of output you can scroll back through.
config.scrollback_lines = 10000


-- ============================================================================
-- Font
-- ============================================================================

config.font = wezterm.font 'Consolas'


-- ============================================================================
-- Renderer
-- ============================================================================

-- -- 'Software' draws on the CPU: works everywhere, but slower.
-- -- If text drawing feels slow, try 'WebGpu' or 'OpenGL' (they use the GPU).
-- config.front_end = 'Software'
-- Draw on the GPU: much faster redraws than 'Software' (CPU).
-- If you see glitches, try 'OpenGL'; 'Software' is the last resort.
config.front_end = 'WebGpu'
config.webgpu_power_preference = 'HighPerformance' -- use the dedicated GPU if you have one
-- Redraw up to 120 times a second (default 60). Set to your monitor's refresh rate.
-- config.max_fps = 120
config.max_fps = 60





-- ============================================================================
-- Colors and cursor
-- ============================================================================

-- -- Base color scheme (gives the 16 ANSI colors).
-- config.color_scheme = 'Tokyo Night'
--
-- -- Overrides on top of the scheme: green "phosphor" text on near-black.
-- -- Kept in ONE table: setting config.colors twice would wipe the first one.
-- config.colors = {
--     -- foreground  = '#33ff33', -- text color
--     -- background  = '#0a0a0a', -- window background
--     -- cursor_bg   = '#33ff33', -- cursor color
--     visual_bell = '#202000', -- color of the bell flash
-- }
-- "Matrix" palette: shades of green and blue on green-tinted black.
-- Kept in ONE table: setting config.colors twice would wipe the first one.
config.colors               = {
    foreground    = '#4af626', -- main text: matrix green
    background    = '#020c06', -- black with a hint of green
    cursor_bg     = '#9dff6a', -- bright lime cursor
    cursor_fg     = '#000000', -- text under the cursor
    cursor_border = '#9dff6a',
    selection_bg  = '#0f3d2a', -- dark green selection
    selection_fg  = '#c8ffd4', -- pale mint selected text
    visual_bell   = '#0a2a14', -- bell flash: dim green

    -- The 16 colors programs use (ls, git, vim, prompts...).
    -- Order: black, red, green, yellow, blue, magenta, cyan, white
    ansi          = {
        '#0a1a10', -- black   -> very dark green
        '#e05561', -- red     -> kept red so errors stand out
        '#2ecc40', -- green   -> classic green
        '#a8e05f', -- yellow  -> lime
        '#2f80ed', -- blue    -> deep blue
        '#3fb8af', -- magenta -> teal
        '#00c8c8', -- cyan    -> cyan
        '#b8e8c8', -- white   -> pale green
    },
    brights       = {
        '#2a4a35', -- bright black   -> grey-green (comments, hints)
        '#ff7b85', -- bright red
        '#5cff7a', -- bright green   -> neon green
        '#d4ff8a', -- bright yellow  -> light lime
        '#5ca8ff', -- bright blue    -> sky blue
        '#6ee7d8', -- bright magenta -> aqua
        '#4dffff', -- bright cyan    -> electric cyan
        '#e8fff0', -- bright white   -> almost white mint
    },

    -- Tab bar colors (used by the flat tab bar: use_fancy_tab_bar = false).
    tab_bar       = {
        background         = '#000a04',
        active_tab         = { bg_color = '#0f3d2a', fg_color = '#5cff7a' },
        inactive_tab       = { bg_color = '#04140b', fg_color = '#2e8b57' },
        inactive_tab_hover = { bg_color = '#0a2a1a', fg_color = '#5ca8ff' },
        new_tab            = { bg_color = '#000a04', fg_color = '#2e8b57' },
        new_tab_hover      = { bg_color = '#0a2a1a', fg_color = '#5ca8ff' },
    },
}

-- Blinking block cursor, blinks every 800 ms.
config.default_cursor_style = 'BlinkingBlock'
config.cursor_blink_rate    = 700
config.cursor_blink_ease_in  = 'Constant' -- blink on/off, no fade
config.cursor_blink_ease_out = 'Constant'
config.animation_fps         = 1          -- no smooth fade frames

-- No ligatures: less work laying out text.
config.harfbuzz_features = { 'calt=0', 'clig=0', 'liga=0' }


-- ============================================================================
-- Keys
-- ============================================================================

-- Leader key: press Ctrl+Q, then within 1 second press the next key.
-- Bindings with mods = 'LEADER' use it.
config.leader = { mods = 'CTRL', key = 'q', timeout_milliseconds = 1000 }

-- Turn off all built-in shortcuts; only the ones below exist.
config.disable_default_key_bindings = true

config.keys = {
    -- ---- For vim / nvim ----------------------------------------------------
    -- Terminals cannot send Ctrl+Space and Ctrl+. as-is, so send
    -- stand-in characters that vim can map instead.
    { mods = 'CTRL',        key = ' ',        action = act.SendKey { key = 'þ' } },
    { mods = 'CTRL',        key = '.',        action = act.SendKey { key = 'ý' } },
    { mods = "CTRL",        key = "[",        action = act.SendKey { key = 'û' } },

    -- Leader pressed twice (Ctrl+Q, Ctrl+Q) sends a real Ctrl+Q to the program.
    { mods = 'LEADER|CTRL', key = 'q',        action = act.SendKey { key = 'q', mods = 'CTRL' } },

    -- ---- Window ------------------------------------------------------------
    -- Alt+Enter: toggle full screen.
    { mods = 'ALT',         key = 'Enter',    action = act.ToggleFullScreen },

    -- Ctrl+Shift+N: open a new window.
    { mods = 'CTRL|SHIFT',  key = 'n',        action = act.SpawnWindow },

    -- Ctrl+Shift+R: reload this config file.
    { mods = 'CTRL|SHIFT',  key = 'r',        action = act.ReloadConfiguration },

    -- Ctrl+Shift+P: command palette (search all WezTerm actions).
    { mods = 'CTRL|SHIFT',  key = 'p',        action = act.ActivateCommandPalette },

    -- ---- Font size ---------------------------------------------------------
    -- Bigger / smaller / reset. Both Ctrl+= and Ctrl+Shift++ work for bigger.
    { mods = 'CTRL',        key = '=',        action = act.IncreaseFontSize },
    { mods = 'CTRL|SHIFT',  key = '+',        action = act.IncreaseFontSize },
    { mods = 'CTRL',        key = '-',        action = act.DecreaseFontSize },
    { mods = 'CTRL|SHIFT',  key = '_',        action = act.DecreaseFontSize },
    { mods = 'CTRL',        key = '0',        action = act.ResetFontSize },

    -- ---- Clipboard ---------------------------------------------------------
    { mods = 'CTRL|SHIFT',  key = 'c',        action = act.CopyTo 'Clipboard' },
    { mods = 'CTRL|SHIFT',  key = 'v',        action = act.PasteFrom 'Clipboard' },

    -- ---- Scrollback, search, copy mode -------------------------------------
    -- Shift+PageUp / PageDown: scroll one page.
    { mods = 'SHIFT',       key = 'PageUp',   action = act.ScrollByPage(-1) },
    { mods = 'SHIFT',       key = 'PageDown', action = act.ScrollByPage(1) },

    -- Ctrl+Shift+F: search the scrollback (not case sensitive).
    { mods = 'CTRL|SHIFT',  key = 'f',        action = act.Search { CaseInSensitiveString = '' } },

    -- Leader [ : copy mode (move with vim keys, v to select, y to copy).
    { mods = 'LEADER',      key = '[',        action = act.ActivateCopyMode },

    -- ---- Panes -------------------------------------------------------------
    -- Leader v: split side by side. Leader s: split top / bottom.
    { mods = 'LEADER',      key = 'v',        action = act.SplitHorizontal { domain = 'CurrentPaneDomain' } },
    { mods = 'LEADER',      key = 's',        action = act.SplitVertical { domain = 'CurrentPaneDomain' } },

    -- Leader h/j/k/l: move focus to the pane left / down / up / right.
    { mods = 'LEADER',      key = 'h',        action = act.ActivatePaneDirection 'Left' },
    { mods = 'LEADER',      key = 'j',        action = act.ActivatePaneDirection 'Down' },
    { mods = 'LEADER',      key = 'k',        action = act.ActivatePaneDirection 'Up' },
    { mods = 'LEADER',      key = 'l',        action = act.ActivatePaneDirection 'Right' },

    -- Leader z: make the current pane fill the tab, press again to undo.
    { mods = 'LEADER',      key = 'z',        action = act.TogglePaneZoomState },

    -- Leader r: resize mode. Arrows resize as many times as you like, Esc exits.
    -- (See config.key_tables below.)
    { mods = 'LEADER',      key = 'r',        action = act.ActivateKeyTable { name = 'resize', one_shot = false } },

    -- Leader x: close the current pane without asking.
    { mods = 'LEADER',      key = 'x',        action = act.CloseCurrentPane { confirm = false } },

    -- ---- Tabs --------------------------------------------------------------
    -- Leader t: new tab.
    { mods = 'LEADER',      key = 't',        action = act.SpawnTab 'CurrentPaneDomain' },

    -- Leader y: list of tabs to pick from.
    { mods = 'LEADER',      key = 'y',        action = act.ShowTabNavigator },

    -- Ctrl+Shift+W: close the current tab without asking.
    { mods = 'CTRL|SHIFT',  key = 'w',        action = act.CloseCurrentTab { confirm = false } },
}

-- Leader 1..9: jump to tab 1..9 (WezTerm counts tabs from 0, hence i - 1).
for i = 1, 9 do
    table.insert(config.keys, {
        mods   = 'LEADER',
        key    = tostring(i),
        action = act.ActivateTab(i - 1),
    })
end

-- Key tables: groups of keys that are only active while a "mode" is on.
config.key_tables = {
    -- Resize mode (started with Leader r): arrows grow/shrink the pane by 5 cells.
    resize = {
        { key = 'LeftArrow',  action = act.AdjustPaneSize { 'Left', 5 } },
        { key = 'RightArrow', action = act.AdjustPaneSize { 'Right', 5 } },
        { key = 'UpArrow',    action = act.AdjustPaneSize { 'Up', 5 } },
        { key = 'DownArrow',  action = act.AdjustPaneSize { 'Down', 5 } },
        { key = 'Escape',     action = 'PopKeyTable' }, -- leave resize mode
    },
}


-- ============================================================================
-- Mouse
-- ============================================================================

config.mouse_bindings = {
    -- Plain click: only finish the text selection, do NOT open links.
    {
        event  = { Up = { streak = 1, button = 'Left' } },
        mods   = 'NONE',
        action = act.CompleteSelection 'PrimarySelection',
    },

    -- Ctrl+click: open the link under the mouse.
    {
        event  = { Up = { streak = 1, button = 'Left' } },
        mods   = 'CTRL',
        action = act.OpenLinkAtMouseCursor,
    },

    -- Swallow the Ctrl+click press, so programs (vim, etc.) do not also get it.
    {
        event  = { Down = { streak = 1, button = 'Left' } },
        mods   = 'CTRL',
        action = act.Nop,
    },
}


return config
