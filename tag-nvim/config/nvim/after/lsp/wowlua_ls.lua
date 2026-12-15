---@type vim.lsp.Config
return {
  cmd = { "wowlua_ls" },
  filetypes = { "lua", "toc" },
  root_dir = function(bufnr, on_dir)
    -- Only attach to WoW addon projects; leave normal Lua projects (including
    -- this Neovim config) to lua-language-server.
    local root = vim.fs.root(bufnr, ".wowluarc.json")
      or vim.fs.root(bufnr, function(name)
        return name:match("%.toc$") ~= nil
      end)
    if root then
      on_dir(root)
    end
  end,
  workspace_required = false,
}
