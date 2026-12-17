return {
  "folke/snacks.nvim",
  opts = {
    image = {
      enabled = true,
      doc = {
        enabled = true, -- render images in documents
        inline = false, -- render images inline in the buffer
        float = true, -- show floating preview on hover if inline is off
        max_width = 80,
        max_height = 40,
      },
    },
    picker = {
      sources = {
        explorer = {
          hidden = true,
          ignored = true,
          layout = { preset = "default", preview = true }, -- floating window instead of sidebar
          auto_close = true, -- close when we move focus away
          jump = { close = true }, -- close when we pick (or 'jump to') a file
        },
        files = { hidden = true, ignored = true },
      },
    },
  },
  keys = {
    {
      "<leader><space>",
      function()
        Snacks.explorer({ cwd = LazyVim.root() })
      end,
      desc = "Explorer Snacks (root dir)",
    },
    {
      "<leader>e",
      function()
        Snacks.explorer()
      end,
      desc = "Explorer (cwd)",
    },
  },
}
