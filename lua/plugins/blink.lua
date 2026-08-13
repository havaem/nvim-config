return { -- override blink.cmp plugin
  "saghen/blink.cmp",
  opts = {
    sources = {
      providers = {
        lsp = { score_offset = 0 },
        path = { score_offset = 1 },
        snippets = { score_offset = 2 },
        buffer = { score_offset = 3 },
      },
    },
  },
}
