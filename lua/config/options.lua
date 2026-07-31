-- Options are automatically loaded before lazy.nvim startup
-- Default options that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/options.lua
-- Add any additional options here

-- Taskbar/window title: "repo-dir [branch]". Wezterm shows only the process
-- name unless the app emits OSC 2 itself (konsole builds a title from /proc).
-- ponytail: branch comes from gitsigns' own global, so no shell call. The
-- get() guard matters — g:gitsigns_head is undefined until gitsigns attaches.
vim.opt.title = true
vim.opt.titlestring = "%{fnamemodify(getcwd(), ':t')}"
  .. "%{get(g:, 'gitsigns_head', '') == '' ? '' : ' [' . g:gitsigns_head . ']'}"

-- LazyVim fills diff gaps with `╱`, which crosshatches whole regions. Blank
-- gaps read like WebStorm's, where absent lines are just absent.
vim.opt.fillchars:append({ diff = " " })
