-- moonfly: picked to sit next to Noctalia's IkaTheme (colors/noctalia.lua stays for `:colorscheme noctalia`)
return {
  {
    "bluz71/vim-moonfly-colors",
    name = "moonfly",
    lazy = false,
    priority = 1000,
    init = function()
      vim.g.moonflyTransparent = true -- show the terminal's pure-black IkaTheme background
      vim.api.nvim_create_autocmd("ColorScheme", {
        pattern = "moonfly",
        callback = function()
          local groups = vim.fn.getcompletion("@keyword", "highlight")
          vim.list_extend(groups, { "Keyword", "Statement", "Conditional", "Repeat", "Include" })
          for _, name in ipairs(groups) do
            local hl = vim.api.nvim_get_hl(0, { name = name, link = false })
            vim.api.nvim_set_hl(0, name, vim.tbl_extend("force", hl, { bold = true }))
          end
        end,
      })
    end,
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "moonfly" } },
}
