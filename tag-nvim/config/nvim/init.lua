-- DOCS: This is our main entrypoint for our setup. Neovim will load this file
-- first and this file is responsible for loading everything else

-- Make Mason-installed tools (LSP servers, formatters, linters) discoverable by
-- `vim.fn.executable` and plugins such as conform.
local mason_bin = vim.fn.stdpath("data") .. "/mason/bin"
local path = vim.env.PATH or ""

if not (":" .. path .. ":"):find(":" .. vim.pesc(mason_bin) .. ":", 1) then
  vim.env.PATH = mason_bin .. ":" .. path
end

-- Load core config
require("core.init").setup()

-- Load plugins with lazy
require("load-plugins").setup()

-- Enable relevant LSP servers
-- These are configured in `after/lsp/*.lua`
--
-- Rust is handled by rustacean.nvim
--
-- Only enable a server whose command is actually installed, otherwise
-- `vim.lsp.enable` logs an "invalid config" error on every startup for each
-- missing binary (ansible, docker, ruff, ty, ...). Install the missing ones with
-- `:MasonInstall <name>` (see `lua/plugins/lsp.lua`).
local servers = require("utils.lsp.handlers").servers

-- Skip a leading `env`, its options, and `NAME=VALUE` assignments so the
-- executable check tests the actual server command instead of `env` itself.
local function resolve_executable(cmd)
  local i = 1
  if cmd[i] == "env" then
    i = i + 1
    while cmd[i] do
      local arg = cmd[i]
      if arg == "--" then
        i = i + 1
        break
      elseif arg:match("^%-") then
        i = i + 1
      elseif arg:match("^[%w_]+=") then
        i = i + 1
      else
        break
      end
    end
  end

  return cmd[i]
end

local function is_installed(name)
  local config = vim.lsp.config[name]
  local cmd = config and config.cmd

  -- Function commands (socket/in-process servers like godot) are always valid.
  if type(cmd) ~= "table" then
    return true
  end

  local executable = resolve_executable(cmd)
  return executable ~= nil and vim.fn.executable(executable) == 1
end

vim.lsp.enable(vim.tbl_filter(is_installed, servers))
