-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Dedicated Python host for Neovim plugins
vim.g.python3_host_prog = vim.fn.expand("~/.local/share/nvim/venv/bin/python")

-- 4-spaced <Tab> as default indentation
vim.opt.expandtab = true -- expand <Tab> into spaces instead of tab character
vim.opt.shiftwidth = 4 -- spaces in one indent level
vim.opt.softtabstop = -1 -- how many cols the cursor moves when we press <Tab>; -1 means "same as shiftwidth"
vim.opt.tabstop = 4 -- display width of real tabs

-- On `:restart`, IGNORE ARGUMENTS: fixes `Snacks.picker` opening after `:restart` when it should only auto-open after `nvim <dir>`!
if vim.v.startreason == "restart" and vim.fn.argc() > 0 then
  vim.cmd("%argdelete | %bwipeout") -- the session reopens everything
end
