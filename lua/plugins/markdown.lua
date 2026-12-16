return {
  {
    "ixru/nvim-markdown",
    ft = { "markdown" },
    -- Optional: Any initialization or setup code goes here
    -- config = function()
    --   -- Your plugin configuration goes here
    -- end,
  },

  -- Disable all markdown linting
  {
    "mfussenegger/nvim-lint",
    opts = {
      linters_by_ft = {
        markdown = {},
      },
    },
  },
}
