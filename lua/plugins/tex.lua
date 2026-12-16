-- VimTeX + Zathura, extends lazyvim.plugins.extras.lang.tex
-- compiler/quickfix settings adapted from github.com/benbrastmckie/nvim
return {
  "lervag/vimtex",
  init = function()
    -- ponytail: plain "zathura" needs xdotool (X11 only); switch back if you ever run X11
    vim.g.vimtex_view_method = "zathura_simple"
    -- vimtex fills in the rest, including -synctex=1
    vim.g.vimtex_compiler_latexmk = { aux_dir = "build", out_dir = "build" }
    vim.g.vimtex_quickfix_mode = 0 -- don't pop quickfix on its own; \le opens it
    vim.g.vimtex_quickfix_ignore_filters = {
      "Underfull",
      "Overfull",
      "specifier changed to",
      "Token not allowed in a PDF string",
      "Package hyperref Warning",
    }
  end,
}
