-- Quint (https://quint.sh) support: filetype detection, syntax highlighting
-- (see ~/.config/nvim/syntax/quint.vim), and language server integration.
-- Requires: npm i -g @informalsystems/quint-language-server

---@type LazySpec
return {
  "AstroNvim/astrocore",
  ---@type AstroCoreOpts
  opts = {
    filetypes = {
      extension = {
        qnt = "quint",
      },
    },
    autocmds = {
      quint_lsp = {
        {
          event = "FileType",
          pattern = "quint",
          desc = "Start Quint language server",
          callback = function(args)
            if vim.fn.executable "quint-language-server" == 1 then
              vim.lsp.start({
                name = "quint",
                cmd = { "quint-language-server", "--stdio" },
                root_dir = vim.fs.root(args.buf, { ".git" }) or vim.fn.getcwd(),
              }, { bufnr = args.buf })
            end
          end,
        },
      },
    },
  },
}
