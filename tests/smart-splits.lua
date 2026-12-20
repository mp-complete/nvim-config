local ok, err = pcall(function()
  require("lze").trigger_load("smart-splits.nvim")
  assert(require("lze").state("smart-splits.nvim") == false, "Smart Splits did not load")
  local config = require("smart-splits.config")
  local issues = config.issues()
  assert(#issues == 0, table.concat(issues, "; "))
  assert(config.move.at_edge == "stop", "Unexpected edge behavior")
  assert(config.resize.amount == 3, "Unexpected resize amount")
end)

if not ok then
  io.stderr:write(tostring(err), "\n")
  vim.cmd("cquit")
end
