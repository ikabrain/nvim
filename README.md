# nvim

My LazyVim configuration.

```sh
git clone git@github.com:ikabrain/nvim.git ~/.config/nvim && nvim
```

## Requirements

### Behaviour

- PDFs open in Zathura, attached to Neovim: quitting Neovim closes every Zathura
  it started, including VimTeX's viewer, and no others (Linux only).
- The Snacks explorer floats, shows hidden and git-ignored files as a full tree,
  and closes once a file is opened. `<leader><space>` opens it at the project
  root, `<leader>e` at the cwd.
- `:restart` after `nvim <dir>` restores the session without reopening the explorer.

### Tools

- `zathura` with `zathura-pdf-mupdf` or `zathura-pdf-poppler`: PDFs and the VimTeX viewer
- `pgrep` (procps): closing Zathura on exit
- `latexmk` (TeX distribution): VimTeX compiler
- `magick` (ImageMagick): PicVim and image rendering
- ghostty, kitty or WezTerm: inline images (kitty graphics protocol)
- `claude`: claudecode.nvim
- `jupytext`: editing `.ipynb` files
- Python venv at `~/.local/share/nvim/venv` with `pynvim` and `jupyter_client`: Molten
- `wlrctl` (optional, wlroots Wayland): focusing the Claude window

[Apache-2.0](LICENSE)
