-- Unique app_id per Neovim instance, so each one only finds/focuses its own Claude window
local app_id = "com.claude.nvim" .. vim.fn.getpid()

-- Terminal process name -> argv that opens a NEW window as its OWN process (so jobstop can close it),
-- tagged with our app_id (so wlrctl can find it) and starting in `dir`. The claude command is appended after.
local terminals = {
  ghostty = function(dir)
    -- without single-instance=false, ghostty hands the window to the running instance and exits immediately
    return { "ghostty", "--gtk-single-instance=false", "--class=" .. app_id, "--working-directory=" .. dir, "-e" }
  end,
  ["wezterm-gui"] = function(dir)
    -- `wezterm` is the launcher binary, `wezterm-gui` is the process that owns the window
    return { "wezterm", "start", "--always-new-process", "--class", app_id, "--cwd", dir, "--" }
  end,
  kitty = function(dir)
    return { "kitty", "--class=" .. app_id, "--directory=" .. dir } -- kitty takes the command as trailing args, no -e
  end,
  alacritty = function(dir)
    return { "alacritty", "--class", app_id, "--working-directory", dir, "-e" }
  end,
  foot = function(dir)
    return { "foot", "--app-id=" .. app_id, "--working-directory=" .. dir } -- same as kitty, no -e
  end,
}
-- $TERM_PROGRAM values that differ from the process name
terminals.WezTerm = terminals["wezterm-gui"]

-- Find the terminal Neovim is drawn in by walking up its parent processes
-- (nvim -> shell -> ... -> terminal); the direct parent is usually just the shell
local function find_terminal()
  local pid = vim.uv.os_getppid()
  if vim.env.TMUX then
    -- tmux's server is a daemon, not a child of the terminal; the attached client is, so start from it
    pid = tonumber(vim.fn.system({ "tmux", "display", "-p", "#{client_pid}" }))
  end
  while pid and pid > 1 do
    local proc = vim.api.nvim_get_proc(pid) -- {name, ppid}; runs `ps` under the hood, fine for a few levels
    if not proc then
      break
    end
    if terminals[proc.name] then
      return terminals[proc.name]
    end
    pid = proc.ppid
  end
  -- Nothing matched (e.g. Neovim over SSH): trust $TERM_PROGRAM as a last resort,
  -- though kitty/alacritty/foot don't set it and tmux overwrites it
  return terminals[vim.env.TERM_PROGRAM]
end

local function open_or_focus(args)
  if vim.fn.executable("wlrctl") == 1 then -- if this is a Wayland-based DE, use wlrctl (provides misc wlroots based extensions)
    vim.system({ "wlrctl", "toplevel", "focus", "app_id:" .. app_id }) -- matches nothing if not open
  end
  vim.cmd("ClaudeCodeOpen " .. (args or "")) -- does nothing if already running
end

return {
  "coder/claudecode.nvim",
  opts = {
    terminal = {
      provider = "external",
      provider_opts = {
        external_terminal_cmd = function(cmd)
          local terminal = find_terminal()
          if not terminal then
            vim.notify(
              "Claude: unknown terminal, add it to `terminals` in plugins/claudecode.lua",
              vim.log.levels.ERROR
            )
            return -- the provider treats nil as "don't launch"
          end
          return vim.list_extend(terminal(vim.fn.getcwd()), vim.split(cmd, " "))
        end,
      },
    },
  },
  config = function(_, opts)
    require("claudecode").setup(opts)
    -- the provider detaches the terminal, so close it ourselves on exit
    vim.api.nvim_create_autocmd("VimLeavePre", {
      callback = function()
        require("claudecode.terminal").close()
      end,
    })
  end,
  keys = {
    {
      "<leader>ac",
      function()
        open_or_focus()
      end,
      desc = "Open/focus Claude",
    },
    {
      "<leader>af",
      function()
        open_or_focus()
      end,
      desc = "Focus Claude",
    },
    {
      "<leader>ar",
      function()
        open_or_focus("--resume")
      end,
      desc = "Resume Claude",
    },
    {
      "<leader>aC",
      function()
        open_or_focus("--continue")
      end,
      desc = "Continue Claude",
    },
  },
}
