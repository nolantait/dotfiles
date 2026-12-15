---@type vim.lsp.Config
return {
  cmd = { "ruff", "server" },
  filetypes = { "python" },
  root_markers = {
    {
      "pyproject.toml",
      "ruff.toml",
      ".ruff.toml",
      "setup.py",
      "setup.cfg",
      "requirements.txt",
      "Pipfile",
    },
    ".git",
  },
  -- Ruff server reads its own settings from `init_options.settings` (see
  -- https://docs.astral.sh/ruff/editors/settings/). The `settings.python.analysis`
  -- options that used to live here are Pyright's and are ignored by Ruff.
  -- Prefer `ty` for completion, hover, and go-to-definition. Ruff stays
  -- focused on linting, code actions, and formatting, and keeps these
  -- capabilities if `ty` is not installed.
  on_init = function(client)
    if vim.fn.executable("ty") == 1 then
      client.server_capabilities.hoverProvider = false
      client.server_capabilities.completionProvider = false
      client.server_capabilities.definitionProvider = false
    end
  end,
  init_options = {
    settings = {
      logLevel = "error",
    },
  },
}
