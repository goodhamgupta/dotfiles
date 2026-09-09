-- Use the locally installed C/C++ language server with AstroNvim.
return {
  "AstroNvim/astrolsp",
  opts = {
    servers = { "clangd" },
    config = {
      clangd = { cmd = { "clangd", "--background-index" } },
    },
    mappings = {
      n = {
        gD = {
          function() vim.lsp.buf.declaration() end,
          desc = "Declaration of current symbol",
          cond = "textDocument/declaration",
        },
      },
    },
  },
}
