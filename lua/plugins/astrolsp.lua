---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    -- Configuration table of features provided by AstroLSP
    features = {
      codelens = true, -- enable/disable codelens refresh on start
      inlay_hints = false, -- enable/disable inlay hints on start
      semantic_tokens = true, -- enable/disable semantic token highlighting
    },
    -- customize lsp formatting options
    formatting = {
      -- control auto formatting on save
      format_on_save = {
        enabled = true, -- enable or disable format on save globally
        allow_filetypes = { -- enable format on save for specified filetypes only
          -- "go",
        },
        ignore_filetypes = { -- disable format on save for specified filetypes
          -- "python",
        },
      },
      disabled = { -- disable formatting capabilities for the listed language servers
        -- disable lua_ls formatting capability if you want to use StyLua to format your lua code
        -- "lua_ls",
      },
      timeout_ms = 1000, -- default format timeout
      -- filter = function(client) -- fully override the default formatting function
      --   return true
      -- end
    },
    -- enable servers that you already have installed without mason
    servers = {
      -- "vtsls", -- Bật TypeScript LSP (vtsls)
      -- "biome", -- Bật Biome LSP để soi và báo lỗi theo biome.json    },
    },
    -- customize language server configuration passed to `vim.lsp.config`
    -- client specific configuration can also go in `lsp/` in your configuration root (see `:h lsp-config`)
    config = {
      -- ["*"] = { capabilities = {} }, -- modify default LSP client settings such as capabilities
    },
    -- customize how language servers are attached
    handlers = {
      -- a function with the key `*` modifies the default handler, functions takes the server name as the parameter
      -- ["*"] = function(server) vim.lsp.enable(server) end

      -- the key is the server that is being setup with `vim.lsp.config`
      -- rust_analyzer = false, -- setting a handler to false will disable the set up of that language server
    },
    -- Configure buffer local auto commands to add when attaching a language server
    autocmds = {
      code_actions_on_save = {
        cond = "textDocument/codeAction",
        {
          event = "BufWritePre",
          desc = "Run code actions on save",
          callback = function(args)
            -- local clients = vim.lsp.get_clients { bufnr = args.buf }
            -- for _, client in ipairs(clients) do
            --   if client:supports_method("textDocument/codeAction", args.buf) then
            --     local encoding = client.offset_encoding or "utf-16"
            --     local range_params = vim.lsp.util.make_range_params(0, encoding)
            --     local params = {
            --       textDocument = range_params.textDocument,
            --       range = range_params.range,
            --       context = {
            --         only = {
            --           "source.addMissingImports",
            --           "source.fixAll",
            --         },
            --         diagnostics = {},
            --       },
            --     }
            --
            --     local result = client:request_sync("textDocument/codeAction", params, 1000, args.buf)
            --     for _, action in ipairs(result and result.result or {}) do
            --       if action.edit then vim.lsp.util.apply_workspace_edit(action.edit, encoding) end
            --       if action.command then
            --         local cmd = type(action.command) == "table" and action.command or action
            --         vim.lsp.util.execute_command(cmd)
            --       end
            --     end
            --   end
            -- end
          end,
        },
      },
    },
    -- mappings to be set up on attaching of a language server
    mappings = {},
    -- A custom `on_attach` function to be run after the default `on_attach` function
    -- takes two parameters `client` and `bufnr`  (`:h lsp-attach`)
    on_attach = function(client, bufnr)
      -- this would disable semanticTokensProvider for all clients
      -- client.server_capabilities.semanticTokensProvider = nil
    end,
  },
}
