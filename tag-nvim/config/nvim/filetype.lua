-- DOCS: Filetype configuration for Neovim

local detect_ansible = function(path)
  local dir = path

  while dir ~= "/" do
    if vim.fn.filereadable(dir .. "/.ansible") == 1 then
      return "yaml.ansible"
    end

    dir = vim.fn.fnamemodify(dir, ":h")
  end

  return "yaml"
end

vim.filetype.add({
  extension = {
    -- Add new filetype for .i3.config files
    ["i3.config"] = "i3config",
    ["sway.config"] = "i3config",
    yml = detect_ansible,
    yaml = detect_ansible,
    avanterules = "markdown",
    baml = "baml",
    mdx = "markdown",
    toc = "toc",
    tx = "conf",
  },
  filename = {
    -- Add new filetype for specific filenames
    ["Brewfile"] = "ruby",
    [".env"] = "env",
    ["gitconfig"] = "gitconfig",
    ["gitignore"] = "gitignore",
  },
  pattern = {
    -- `.env.local`, `.env.production`, etc. use a dedicated filetype so the
    -- bash language server does not attach to them.
    ["%.env%.[%w_.-]+$"] = "env",
    -- Docker Compose files get a dedicated filetype so the Docker language
    -- server attaches to them without also grabbing every other YAML file.
    -- See `after/lsp/docker.lua` and `lua/plugins/treesitter.lua`.
    ["[Dd]ocker%-[Cc]ompose.*%.ya?ml"] = "yaml.docker-compose",
    ["compose.*%.ya?ml"] = "yaml.docker-compose",
  },
})
