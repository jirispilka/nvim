-- Tell wezterm we're in nvim so it can shrink its font (see ~/.wezterm.lua).
local function set_user_var(name, value)
  io.write(string.format('\027]1337;SetUserVar=%s=%s\007', name, vim.base64.encode(value)))
end

vim.api.nvim_create_autocmd('VimEnter', { callback = function() set_user_var('IN_NVIM', '1') end })
vim.api.nvim_create_autocmd('VimLeave', { callback = function() set_user_var('IN_NVIM', '0') end })
