# nvim

My LazyVim configuration.

```sh
git clone git@github.com:ikabrain/nvim.git ~/.config/nvim && nvim
```

## Requirements

### Behaviour

- PDFs open in Zathura, attached to Neovim: quitting Neovim closes every Zathura
  it started, including VimTeX's viewer, and no others (Linux only).
- Directories and the explorer keys open yazi in a float showing dotfiles:
  `<leader><space>` at the project root, `<leader>e` at the cwd, `<leader>E` at
  the current file. `<c-s>` inside yazi greps that directory with Snacks.picker.
- `:restart` after `nvim <dir>` restores the session without reopening yazi.
- `nvim <dir>` makes `<dir>` the working directory, so root-dir keys start there.

### Tools

- `zathura` with `zathura-pdf-mupdf` or `zathura-pdf-poppler`: PDFs and the VimTeX viewer
- `pgrep` (procps): closing Zathura on exit
- `latexmk` (TeX distribution): VimTeX compiler
- `magick` (ImageMagick): PicVim and image rendering
- ghostty, kitty or WezTerm: inline images (kitty graphics protocol)
- `yazi` (with `ya`): file manager
- `realpath` (coreutils): copying relative paths from yazi
- `claude`: claudecode.nvim
- `jupytext`: editing `.ipynb` files
- Python venv at `~/.local/share/nvim/venv` with `pynvim` and `jupyter_client`: Molten
- `wlrctl` (optional, wlroots Wayland): focusing the Claude window

[Apache-2.0](LICENSE)
