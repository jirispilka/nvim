# nvim

My [LazyVim](https://github.com/LazyVim/LazyVim) config.

```sh
git clone https://github.com/jirispilka/nvim ~/.config/nvim
```

Baseline is LazyVim, not vanilla Neovim — LazyVim already changes a lot on its
own. Everything below is what *this* config changes on top of it, and why.

## Files

| File | What it is |
| --- | --- |
| `lua/plugins/islands.lua` | WebStorm Island Dark theme, built on tokyonight. Every hex sampled from a WebStorm capture. |
| `lua/plugins/gitsigns.lua` | gitsigns + `<leader>gd` side-by-side diff |
| `lua/plugins/diffview.lua` | diffview.nvim, defaults |
| `lua/config/wezterm.lua` | lets wezterm shrink its font while nvim is running |
| `lua/config/options.lua` | window title, diff fillchars |
| `lua/config/autocmds.lua` | file reload + autosave |
| `lua/plugins/example.lua` | LazyVim starter sample, inert (`if true then return {} end`) |

`lazy-lock.json` is tracked, so `:Lazy restore` rolls back a bad update.

## Overrides

| Setting | Inherited | Here | Why |
| --- | --- | --- | --- |
| `fillchars.diff` | `╱` (LazyVim) | `" "` | LazyVim crosshatches diff **filler** lines — the gap where the other pane has lines this one doesn't. Nothing was deleted there, so whole regions read as loud diagonal noise. Blank gaps match WebStorm. |
| `DiffDelete` | pink `#3a2426` | flat `#1f2024`, `fg == bg` | Same reason: `DiffDelete` only ever paints filler, never real deleted text. A red block is a lie. `fg == bg` hides the glyph too. |
| `checktime` | `FocusGained`, `TermClose`, `TermLeave` (LazyVim) | adds `CursorHold`, `CursorHoldI`, `BufEnter` | LazyVim only re-checks disk when you refocus the window, so a file rewritten while nvim stays focused (formatter, `git checkout`, coding agent) goes stale. |
| autosave | none | `FocusLost`, `BufLeave`, `InsertLeave`, `CursorHold` | WebStorm habit. |
| `title` / `titlestring` | off | `repo-dir [branch]` | Konsole/wezterm otherwise show only the process name. Branch comes from `g:gitsigns_head`, so no shell call. |

Untouched but worth knowing: `diffopt=…,linematch:40` and `autoread` are
Neovim **built-in** defaults, not ours — `linematch` is what gives word-level
intra-line diff highlighting. `updatetime=200` is LazyVim's, and it's what
makes every `CursorHold` rule above fire promptly.

### Autosave details

Two non-obvious choices, both deliberate:

- **`noautocmd write`.** Skips `BufWritePre`, so an idle save never runs conform
  on half-typed code. An explicit `:w` still formats. That's the same split
  WebStorm has between autosave and reformat. Drop `noautocmd` if you want
  autosave to format too.
- **No `CursorHoldI`.** Saving mid-word makes file watchers (`vite`,
  `tsc --watch`) rebuild syntactically broken code.

Skipped `auto-save.nvim`: the plugin is that autocmd plus a debounce, and
`updatetime` already debounces.

Guards, so autosave never errors or writes nonsense: skips unmodified,
`readonly`, non-`modifiable`, `buftype ~= ""` (terminal, help, quickfix,
neo-tree) and unnamed `[No Name]` buffers.

## Keymaps

| Key | Action |
| --- | --- |
| `<leader>gd` | `Gitsigns diffthis` — side-by-side diff of the current file in the current window. The WebStorm `Ctrl+D` equivalent. |

`<leader>gd` does not collide with LazyVim's bare `gd` (LSP go-to-definition).
`:Gitsigns diffthis HEAD` diffs against a commit instead of the index.
`DiffviewOpen` is still there for full-repo, multi-file review.
