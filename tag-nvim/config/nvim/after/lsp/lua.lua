---@type vim.lsp.Config
return {
  cmd = { "lua-language-server" },
  filetypes = { "lua" },
  root_dir = function(bufnr, on_dir)
    -- wowlua-ls owns WoW addon projects (see after/lsp/wowlua_ls.lua). Don't
    -- attach the general-purpose Lua server there too, otherwise every
    -- diagnostic and completion is reported twice.
    if
      vim.fs.root(bufnr, ".wowluarc.json")
      or vim.fs.root(bufnr, function(name)
        return name:match("%.toc$") ~= nil
      end)
    then
      return
    end

    local root = vim.fs.root(bufnr, {
      ".luarc.json",
      ".luarc.jsonc",
      ".luacheckrc",
      ".stylua.toml",
      "stylua.toml",
      "selene.toml",
      "selene.yml",
      ".git",
    })
    if root then
      on_dir(root)
    end
  end,
  on_init = function(client)
    if client.workspace_folders then
      local path = client.workspace_folders[1].name
      if
        path ~= vim.fn.stdpath("config")
        and (
          vim.uv.fs_stat(path .. "/.luarc.json")
          or vim.uv.fs_stat(path .. "/.luarc.jsonc")
        )
      then
        return
      end
    end

    local lua_settings = client.config.settings.Lua
    if type(lua_settings) ~= "table" then
      lua_settings = {}
    end
    ---@cast lua_settings table<string, any>

    client.config.settings.Lua =
      vim.tbl_deep_extend("force", lua_settings, {
        runtime = {
          -- Tell the language server which version of Lua you're using (most
          -- likely LuaJIT in the case of Neovim)
          version = "LuaJIT",
          -- Tell the language server how to find Lua modules same way as Neovim
          -- (see `:h lua-module-load`)
          path = {
            "lua/?.lua",
            "lua/?/init.lua",
          },
        },
        -- Make the server aware of Neovim runtime files
        workspace = {
          checkThirdParty = false,
          library = {
            vim.env.VIMRUNTIME,
            -- Depending on the usage, you might want to add additional paths
            -- here.
            -- '${3rd}/luv/library'
            -- '${3rd}/busted/library'
          },
          -- Or pull in all of 'runtimepath'.
          -- NOTE: this is a lot slower and will cause issues when working on
          -- your own configuration.
          -- See https://github.com/neovim/nvim-lspconfig/issues/3189
          -- library = {
          --   vim.api.nvim_get_runtime_file('', true),
          -- }
        },
      })
  end,
  settings = {
    Lua = {
      completion = {
        callSnippet = "Replace",
      },
      doc = {
        privateName = { "^_" },
      },
      diagnostics = {
        globals = {
          "vim",
          "vim.g",
          "it",
          "describe",
          "before_each",
          "after_each",
        },
      },
      hint = {
        enable = true,
        setType = false,
        paramType = true,
        paramName = "Disable",
        semicolon = "Disable",
        arrayIndex = "Disable",
      },
      format = { enable = true },
      telemetry = { enable = false },
      semantic = { enable = true },
      codeLens = { enable = true },
      workspace = {
        checkThirdParty = false,
      },
    },
  },
}
