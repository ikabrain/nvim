-- Clipboard manager for lazyvim

return {
  "atiladefreitas/lazyclip",
  event = "VeryLazy",
  config = function()
    require("lazyclip").setup()
  end,
}
