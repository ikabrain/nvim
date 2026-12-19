return {
  "mikavilpas/yazi.nvim",
  version = "*",
  event = "VeryLazy",
  dependencies = { { "nvim-lua/plenary.nvim", lazy = true } },
  init = function()
    vim.g.loaded_netrwPlugin = 1 -- netrw never loads; yazi opens directories
  end,
  keys = {
    {
      "<leader><space>",
      function()
        require("yazi").yazi(nil, LazyVim.root())
      end,
      desc = "Yazi (root dir)",
    },
    {
      "<leader>fe",
      function()
        require("yazi").yazi(nil, LazyVim.root())
      end,
      desc = "Yazi (root dir)",
    },
    { "<leader>e", "<cmd>Yazi cwd<cr>", desc = "Yazi (cwd)" },
    { "<leader>fE", "<cmd>Yazi cwd<cr>", desc = "Yazi (cwd)" },
    { "<leader>E", "<cmd>Yazi<cr>", desc = "Yazi (current file)" },
  },
  opts = {
    open_for_directories = true,
    hooks = {
      -- show dotfiles, like the old explorer; yazi never hides gitignored files
      on_yazi_ready = function(_, _, api)
        api:emit_to_yazi({ "hidden", "show" })
      end,
    },
    integrations = {
      grep_in_directory = "snacks.picker",
      grep_in_selected_files = "snacks.picker",
      picker_add_copy_relative_path_action = "snacks.picker",
    },
  },
}
