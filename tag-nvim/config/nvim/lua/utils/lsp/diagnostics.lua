-- DOCS: LSP diagnostics configuration

local M = {}

local function setup_diagnostic_config()
  local icons = require("globals.icons")
  local severity = vim.diagnostic.severity
  local utils = require("core.utils")

  vim.diagnostic.config({
    signs = {
      text = {
        [severity.ERROR] = icons.error,
        [severity.WARN] = icons.warn,
        [severity.HINT] = icons.hint,
        [severity.INFO] = icons.info,
      },
    },
    severity_sort = true,
    update_in_insert = false,
    underline = true,
    float = {
      focused = false,
      focusable = true,
      style = "minimal",
      border = utils.border("FloatBorder"),
      source = "if_many",
      max_width = 100,
    },
  })
end

function M.setup()
  setup_diagnostic_config()
end

return M
