return {
  "folke/snacks.nvim",
  opts = {
    explorer = { enabled = false }, -- yazi.nvim handles directories and the explorer keys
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
        files = { hidden = true, ignored = true },
      },
      win = {
        input = {
          keys = {
            ["<C-y>"] = { "yazi_copy_relative_path", mode = { "n", "i" } },
          },
        },
      },
    },
  },
}
