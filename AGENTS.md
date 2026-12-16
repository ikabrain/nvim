# AGENTS.md

LazyVim config on lazy.nvim.

## Check custom plugins first

Before adding or changing a plugin, keymap or option, read:

- `lua/plugins/*.lua` (custom specs)
- `lazyvim.json` (enabled extras)
- `local/` (vendored plugins)

Extend what exists instead of duplicating it.

## Style

Lua is formatted with stylua (`stylua.toml`), 2-space indent.

## Commits

After every atomic change, make one commit with a very short Conventional Commit
subject, e.g. `fix(tex): open zathura`. Never batch unrelated changes.

## Size limit

Keep this file under 250 lines. After editing it, verify with `wc -l AGENTS.md`.
