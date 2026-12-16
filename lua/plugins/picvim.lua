-- PicVim: pan, zoom and rotate image files. Vendored and patched in local/picvim.
return {
  dir = vim.fn.stdpath("config") .. "/local/picvim",
  name = "picvim",
  dependencies = { "folke/snacks.nvim" },
  config = function()
    local types = { png = true, jpg = true, jpeg = true, gif = true, bmp = true, ico = true }
    local buf = require("snacks.image.buf")
    local attach = buf.attach
    -- snacks must not draw files PicVim or Zathura (config/autocmds.lua) own; previews pass opts.src and still work
    buf.attach = function(b, opts)
      local ext = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(b), ":e")
      if not (opts and opts.src) and (types[ext] or ext:lower() == "pdf") then
        return
      end
      return attach(b, opts)
    end
    require("picvim").setup()
  end,
}
