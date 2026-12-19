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

Plugin version bumps in `lazy-lock.json` get their own commit without asking,
e.g. `chore(lock): update plugins`. A new plugin's lock entry goes with that plugin.

When all changes are done, ask the user before pushing to GitHub.

## Requirements

README `## Requirements` is the list of what this config promises and needs:

- **Behaviour**: something the user asked the config to guarantee, written as the
  observable result, e.g. "quitting Neovim closes Zathura".
- **Tool**: an executable, library or runtime the config calls that neither
  lazy.nvim nor Mason installs, written as `` `tool`: what needs it ``. Mark it
  "(optional)" when the config still works without it.

Before updating any docs, check the diff for a new requirement of either kind
and add it to that list in the same task.

## Size limit

Keep this file under 250 lines. After editing it, verify with `wc -l AGENTS.md`.
