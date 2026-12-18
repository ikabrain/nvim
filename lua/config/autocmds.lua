-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
--
-- Add any additional autocmds here
-- with `vim.api.nvim_create_autocmd`
--
-- Or remove existing autocmds by their group name (which is prefixed with `lazyvim_` for the defaults)
-- e.g. vim.api.nvim_del_augroup_by_name("lazyvim_wrap_spell")

-- 2-spaced <Tab>: Langs that are exceptions to default 4-space
vim.api.nvim_create_autocmd("FileType", {
  pattern = { "toml", "yaml", "json", "lua", "tex" },
  callback = function()
    vim.opt_local.shiftwidth = 2
    vim.opt_local.tabstop = 2
    vim.opt_local.softtabstop = 2
  end,
})

-- PDFs open in Zathura, and every Zathura this Neovim started closes with it.
-- VimTeX detaches its viewer, so tag child processes by env var and find them on exit.
-- ponytail: Linux only (/proc), and nothing runs if Neovim is SIGKILLed
vim.env.NVIM_ZATHURA_OWNER = tostring(vim.fn.getpid())

vim.api.nvim_create_autocmd("BufReadCmd", {
  pattern = { "*.pdf", "*.PDF" },
  callback = function(ev)
    if vim.fn.executable("zathura") == 0 then
      vim.notify("zathura is not installed, cannot open " .. ev.file, vim.log.levels.ERROR)
      return
    end
    vim.fn.jobstart({ "zathura", vim.fn.fnamemodify(ev.file, ":p") }, {
      -- zathura stays running with a blank window when it fails, so surface its errors
      on_stderr = function(_, lines)
        for _, line in ipairs(lines) do
          if line:match("^error:") then
            vim.notify("zathura: " .. line, vim.log.levels.ERROR)
          end
        end
      end,
    })
    vim.schedule(function()
      Snacks.bufdelete(ev.buf)
    end)
  end,
})

vim.api.nvim_create_autocmd("VimLeavePre", {
  callback = function()
    local tag = "\0NVIM_ZATHURA_OWNER=" .. vim.fn.getpid() .. "\0"
    for _, pid in ipairs(vim.fn.systemlist({ "pgrep", "-x", "zathura" })) do
      local file = io.open("/proc/" .. pid .. "/environ", "rb")
      if file then
        if ("\0" .. file:read("*a")):find(tag, 1, true) then
          vim.uv.kill(tonumber(pid), "sigterm")
        end
        file:close()
      end
    end
  end,
})
