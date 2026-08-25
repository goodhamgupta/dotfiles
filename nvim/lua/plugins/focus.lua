-- Golden-ratio autoresize of the focused window, mirroring roman/golden-ratio
-- from ~/.vimrc. width/height = 0 means resize to the golden ratio (1.618).
---@type LazySpec
return {
  "nvim-focus/focus.nvim",
  version = "*",
  lazy = false,
  opts = {
    autoresize = {
      enable = true,
      width = 0,
      height = 0,
      minwidth = 20,
      minheight = 5,
      height_quickfix = 10,
    },
    split = {
      bufnew = false,
      tmux = false,
    },
    -- resize-only: leave numbers, cursorline, signcolumn etc. untouched,
    -- the way golden-ratio behaves in vim
    ui = {
      number = false,
      relativenumber = false,
      hybridnumber = false,
      absolutenumber_unfocussed = false,
      cursorline = false,
      cursorcolumn = false,
      colorcolumn = { enable = false },
      signcolumn = false,
      winhighlight = false,
    },
  },
  config = function(_, opts)
    require("focus").setup(opts)

    -- Skip transient UI windows. neo-tree is intentionally NOT excluded so
    -- the explorer grows when focused, like NERDTree with golden-ratio.
    local ignore_buftypes = { "prompt", "popup" }
    local ignore_filetypes = { "avante", "AvanteInput", "AvanteSelectedFiles" }

    local augroup = vim.api.nvim_create_augroup("UserFocusDisable", { clear = true })
    vim.api.nvim_create_autocmd("WinEnter", {
      group = augroup,
      desc = "Disable focus autoresize for special buftypes",
      callback = function() vim.w.focus_disable = vim.tbl_contains(ignore_buftypes, vim.bo.buftype) end,
    })
    vim.api.nvim_create_autocmd("FileType", {
      group = augroup,
      desc = "Disable focus autoresize for special filetypes",
      callback = function() vim.b.focus_disable = vim.tbl_contains(ignore_filetypes, vim.bo.filetype) end,
    })
  end,
}
