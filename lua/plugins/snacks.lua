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
        },
        files = {
          hidden = true,
          ignored = true,
        },
      },
    },
  },
}
