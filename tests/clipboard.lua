local original_has = vim.fn.has
local original_clipboard = vim.g.clipboard

local function reload_options(wsl)
  vim.fn.has = function(feature)
    if feature == "wsl" then
      return wsl and 1 or 0
    end
    return original_has(feature)
  end
  package.loaded["config.options"] = nil
  require("config.options")
end

local ok, err = pcall(function()
  vim.g.clipboard = nil
  reload_options(true)
  local clipboard = vim.g.clipboard
  assert(type(clipboard) == "table", "WSL must explicitly select the Windows clipboard")
  for _, register in ipairs({ "+", "*" }) do
    assert(clipboard.copy[register][1] == "clip.exe", "WSL copy must use clip.exe")
    assert(clipboard.paste[register][1] == "powershell.exe", "WSL paste must use PowerShell")
  end
  assert(clipboard.cache_enabled == 0, "Windows clipboard changes must remain visible")

  vim.g.clipboard = nil
  reload_options(false)
  assert(vim.g.clipboard == nil, "Non-WSL must retain clipboard autodetection")

  vim.g.clipboard = "osc52"
  reload_options(false)
  assert(vim.g.clipboard == "osc52", "Non-WSL must preserve an explicit provider")
end)

vim.fn.has = original_has
vim.g.clipboard = original_clipboard
if not ok then
  io.stderr:write(tostring(err), "\n")
  vim.cmd("cquit")
end
