---@type LazySpec
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = function(_, opts)
    -- opts.filesystem.filtered_items.hide_dotfiles = false
    -- opts.filesystem.filtered_items.hide_gitignored = false
    local astro, get_icon = require "astrocore", require("astroui").get_icon
    local git_available = vim.fn.executable "git" == 1
    local sources = {
      { source = "filesystem", display_name = get_icon("FolderClosed", 1, true) .. "File" },
      { source = "buffers", display_name = get_icon("DefaultFile", 1, true) .. "Bufs" },
      { source = "diagnostics", display_name = get_icon("Diagnostic", 1, true) .. "Diagnostic" },
      {
        source = "document_symbols",
        display_name = " " .. "Symbols",
      },
    }
    if git_available then
      table.insert(sources, 3, { source = "git_status", display_name = get_icon("Git", 1, true) .. "Git" })
    end

    opts = astro.extend_tbl(opts, {
      sources = {
        "filesystem",
        "buffers",
        git_available and "git_status" or nil,
        "document_symbols",
      },
      source_selector = {
        sources = sources,
      },
      window = {
        width = 45,
      },
      filesystem = {
        filtered_items = {
          hide_dotfiles = false,
          hide_gitignored = false,
        },
      },
    })
    return opts
  end,
}
