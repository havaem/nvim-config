local map = vim.keymap.set
local merge = require("utils").merge
local ENV = require "env"

local defaultOptions = { noremap = true, silent = true }
-- editor
map(
  "n",
  "<Leader>r",
  function() require("astrocore").reload() end,
  merge(defaultOptions, { desc = "Reload AstroCore" })
)
-- save file
map("i", "<C-S>", function() vim.cmd "write" end, merge(defaultOptions, { desc = "Save file" }))

-- buffer
map({ "n", "i" }, "<C-t>", "<C-o>", { remap = true })
map(
  "n",
  "<A-1>",
  function() require("astrocore.buffer").nav_to(1) end,
  merge(defaultOptions, { desc = "Switch to tab 1" })
)
map(
  "n",
  "<A-2>",
  function() require("astrocore.buffer").nav_to(2) end,
  merge(defaultOptions, { desc = "Switch to tab 2" })
)
map(
  "n",
  "<A-3>",
  function() require("astrocore.buffer").nav_to(3) end,
  merge(defaultOptions, { desc = "Switch to tab 3" })
)
map(
  "n",
  "<A-4>",
  function() require("astrocore.buffer").nav_to(4) end,
  merge(defaultOptions, { desc = "Switch to tab 4" })
)
map(
  "n",
  "<A-5>",
  function() require("astrocore.buffer").nav_to(5) end,
  merge(defaultOptions, { desc = "Switch to tab 5" })
)
map(
  "n",
  "<A-6>",
  function() require("astrocore.buffer").nav_to(6) end,
  merge(defaultOptions, { desc = "Switch to tab 6" })
)
map(
  "n",
  "<A-7>",
  function() require("astrocore.buffer").nav_to(7) end,
  merge(defaultOptions, { desc = "Switch to tab 7" })
)
map(
  "n",
  "<A-8>",
  function() require("astrocore.buffer").nav_to(8) end,
  merge(defaultOptions, { desc = "Switch to tab 8" })
)
map(
  "n",
  "<A-9>",
  function() require("astrocore.buffer").nav_to(9) end,
  merge(defaultOptions, { desc = "Switch to tab 9" })
)
map(
  "n",
  "<A-0>",
  function() require("astrocore.buffer").nav_to(#vim.api.nvim_list_bufs()) end,
  { desc = "Switch to last buffer" }
)
-- editor
-- hover with space K
map("n", "<Leader>k", function() vim.lsp.buf.hover() end, merge(defaultOptions, { desc = "Show information" }))
-- variable
map("n", "<F2>", function() vim.lsp.buf.rename() end, merge(defaultOptions, { desc = "Rename a variable" }))

-- remove not cut
map("v", "p", '"_dP', defaultOptions)
map("n", "d", '"_d', defaultOptions)
map("n", "D", '"_D', defaultOptions)
map("n", "x", '"_x', defaultOptions)
map("n", "X", '"_X', defaultOptions)
map("n", "c", '"_c', defaultOptions)
map("n", "C", '"_C', defaultOptions)
map("v", "d", '"_d', defaultOptions)
-- map("v", "x", '"_x', defaultOptions)
map("v", "c", '"_c', defaultOptions)

-- motion
map("n", "<S-j>", function() vim.cmd ":+10" end, merge(defaultOptions, { desc = "Move 10 lines down" }))
map("n", "<S-k>", function()
  local needMove = vim.fn.line "." - 10
  if needMove < 1 then needMove = 1 end
  vim.cmd(":" .. needMove)
end, merge(defaultOptions, { desc = "Move 10 lines up" }))

-- indent and unindent
map("n", "<Tab>", ">>", merge(defaultOptions, { desc = "Indent line" }))
map("n", "<S-Tab>", "<<", merge(defaultOptions, { desc = "Unindent line" }))

map("i", "<C-b>", "<Home>", merge(defaultOptions, { desc = "Move to beginning of line" }))
map("i", "<C-e>", "<End>", merge(defaultOptions, { desc = "Move to end of line" }))
map("i", "<C-h>", "<Left>", merge(defaultOptions, { desc = "Move left" }))
map("i", "<C-l>", "<Right>", merge(defaultOptions, { desc = "Move right" }))
map("i", "<C-j>", "<Down>", merge(defaultOptions, { desc = "Move down" }))
map("i", "<C-k>", "<Up>", merge(defaultOptions, { desc = "Move up" }))

--terminal
map("t", "<A-q>", "<C-\\><C-N>", { desc = "terminal escape terminal mode" })
map({ "n", "t" }, "<F8>", function()
  local toggleterm = require "toggleterm.terminal"
  -- length of terminal
  local terminalList = toggleterm.get_all() or 0
  local terminalCount = #terminalList + 1
  vim.cmd(":" .. terminalCount .. "ToggleTerm")
end, defaultOptions)

if vim.g.vscode then
  local vscode = require "vscode"
  map(
    { "n", "x", "i", "v" },
    "<C-d>",
    function()
      vscode.with_insert(function() vscode.action "editor.action.addSelectionToNextFindMatch" end)
    end,
    merge(defaultOptions, {
      desc = "VSCode intergration",
    })
  )
end
-- ctrl key map
map("n", "<C-a>", "ggVG", merge(defaultOptions, { desc = "Select all text" }))

local super_log = require "custom.super_log"
map({ "n", "v" }, "<C-A-l>", function() super_log.log_variable() end, merge(defaultOptions, { desc = "Log variable" }))
map(
  { "n", "v" },
  ENV.MENU_KEY .. "l",
  function() super_log.log_variable() end,
  merge(defaultOptions, { desc = "Log variable" })
)
map(
  { "n", "v" },
  ENV.MENU_KEY .. "L",
  function() super_log.log_variable(true) end,
  merge(defaultOptions, { desc = "Log variable with type" })
)
if not vim.g.vscode then require("which-key").add {
  { ENV.MENU_KEY, group = "⚡ " .. ENV.USERNAME },
} end

-- Ctrl + alt + o to sort import in typescript and javascript
map({ "n", "v" }, "<C-A-o>", function()
  if vim.fn.exists ":VtsExec" > 0 then vim.cmd "VtsExec organize_imports" end
end, merge(defaultOptions, { desc = "Organize imports" }))
