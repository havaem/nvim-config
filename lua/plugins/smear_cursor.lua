-- Cursor trail ("smear") for terminal Neovim, e.g. Windows Terminal / WSL.
-- Neovide draws its own trail (see lua/neovide.lua), so this is skipped there.
---@type LazySpec
return {
  "sphamba/smear-cursor.nvim",
  event = "VeryLazy",
  cond = not vim.g.neovide,
  opts = {
    -- Smear color. "none" follows the text color at the target cell; a hex
    -- color like "#f5e0dc" or a highlight group name also works. Windows
    -- Terminal overrides the cursor color, so set this explicitly.
    cursor_color = "none",

    -- Where to smear
    smear_between_buffers = true,
    smear_between_neighbor_lines = true,
    scroll_buffer_space = true,
    smear_insert_mode = true,
    smear_to_cmd = true,
    vertical_bar_cursor_insert_mode = true,

    -- Set to true if your terminal font has the "Symbols for Legacy
    -- Computing" block (Cascadia Code 2404+ does); makes the trail smoother.
    legacy_computing_symbols_support = false,

    -- Dynamics: a long, fluid tail that snaps back quickly (fish-like).
    stiffness = 0.8, -- head speed              default 0.6   [0, 1]
    trailing_stiffness = 0.45, -- tail speed              default 0.45  [0, 1]
    trailing_exponent = 2.0, -- tail thinning           default 3.0
    damping = 0.85, -- elasticity              default 0.85  [0, 1]
    anticipation = 0.1, -- backwards pull on start default 0.2
    max_length = 25, -- tail length (cells)     default 25
    distance_stop_animating = 0.5, -- default 0.1, higher = stops sooner

    -- Insert mode: short, snappy tail
    stiffness_insert_mode = 0.7,
    trailing_stiffness_insert_mode = 0.7,
    damping_insert_mode = 0.9,
    max_length_insert_mode = 1.0,

    -- Avoid the trail drawing over the real cursor; hide_target_hack fixes a
    -- "double cursor" in terminals that ignore the guicursor hide trick.
    never_draw_over_target = true,
    hide_target_hack = true,

    time_interval = 17, -- ms per frame (~60 fps); raise if the terminal lags
    filetypes_disabled = { "neo-tree", "lazy", "mason", "snacks_dashboard" },
  },
}
