return {
  -- Image rendering for Molten output
  {
    "3rd/image.nvim",
    opts = {
      backend = "kitty", -- Ghostty and WezTerm speak the kitty graphics protocol
      integrations = { markdown = { enabled = false } }, -- snacks.nvim renders markdown images
      hijack_file_patterns = {}, -- PicVim and snacks.nvim open image files
      max_width = 100,
      max_height = 20,
      max_height_window_percentage = math.huge,
      max_width_window_percentage = math.huge,
      window_overlap_clear_enabled = true,
    },
  },

  -- Molten for executing code
  {
    "benlubas/molten-nvim",
    version = "^1.0.0",
    dependencies = { "3rd/image.nvim" },
    build = ":UpdateRemotePlugins",
    init = function()
      vim.g.molten_image_provider = "image.nvim"
      vim.g.molten_output_win_max_height = 20
      -- Optional: Keymaps for Molten
      vim.keymap.set("n", "<localleader>mi", ":MoltenInit<CR>", { desc = "Initialize the plugin" })
      vim.keymap.set("n", "<localleader>me", ":MoltenEvaluateOperator<CR>", { desc = "run operator selection" })
      vim.keymap.set("v", "<localleader>mv", ":<C-u>MoltenEvaluateVisual<CR>gv", { desc = "execute visual selection" })
    end,
  },

  -- Jupytext to read/write .ipynb files as clean text
  {
    "GCBallesteros/jupytext.nvim",
    opts = {
      style = "markdown",
      output_extension = "md",
      force_ft = "markdown",
    },
  },
}
