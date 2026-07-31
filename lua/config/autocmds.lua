-- Autocmds are automatically loaded on the VeryLazy event
-- Default autocmds: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/autocmds.lua
-- Add any additional autocmds here

-- `autoread` reloads a changed file, but only when something calls `checktime`.
-- LazyVim does that on FocusGained, which misses files rewritten while nvim
-- stays focused (an external formatter, a git checkout, an agent). updatetime
-- is 200ms, so CursorHold makes that near-immediate.
-- ponytail: no timer/polling — CursorHold already fires on idle.
vim.api.nvim_create_autocmd({ "CursorHold", "CursorHoldI", "BufEnter" }, {
  group = vim.api.nvim_create_augroup("checktime_idle", { clear = true }),
  callback = function()
    if vim.o.buftype ~= "nofile" then
      vim.cmd("checktime")
    end
  end,
})

-- WebStorm-style autosave. `noautocmd` is the point: it skips BufWritePre, so
-- an idle save never runs conform on half-typed code. An explicit `:w` still
-- formats, which is the same split WebStorm has between autosave and reformat.
-- ponytail: no auto-save.nvim — the plugin is this autocmd plus a debounce, and
-- CursorHold already debounces via updatetime (200ms).
-- CursorHoldI is deliberately absent: saving mid-word makes file watchers
-- (vite, tsc --watch) rebuild on syntactically broken code.
vim.api.nvim_create_autocmd({ "FocusLost", "BufLeave", "InsertLeave", "CursorHold" }, {
  group = vim.api.nvim_create_augroup("autosave", { clear = true }),
  callback = function(ev)
    local buf = ev.buf
    if not vim.bo[buf].modified or vim.bo[buf].readonly then
      return
    end
    -- Real, named, on-disk file buffers only — skips terminals, help, quickfix,
    -- oil/neo-tree, and `[No Name]`, where write errors or writes nonsense.
    if vim.bo[buf].buftype ~= "" or not vim.bo[buf].modifiable then
      return
    end
    if vim.api.nvim_buf_get_name(buf) == "" then
      return
    end
    vim.api.nvim_buf_call(buf, function()
      vim.cmd("silent! noautocmd lockmarks write")
    end)
  end,
})
