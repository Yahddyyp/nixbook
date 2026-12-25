-- Open yazi on bare startup
local function open_yazi_on_startup()
  if vim.fn.argc() > 0 then
    return
  end

  local lines = vim.api.nvim_buf_get_lines(0, 0, -1, false)
  if #lines > 1 or (#lines == 1 and lines[1] ~= "") then
    return
  end

  vim.schedule(function()
    vim.cmd("Yazi cwd")
  end)
end

open_yazi_on_startup()
