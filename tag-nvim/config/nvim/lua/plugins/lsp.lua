-- DOCS: LSP setup with mason which will handle the installation of LSP servers

local icons = require("globals.icons")

return {
  {
    -- Provides base server configurations resolved by `vim.lsp.config`
    -- alongside our overrides in `after/lsp/*.lua`.
    "neovim/nvim-lspconfig",
    lazy = false,
  },
  {
    "mason-org/mason.nvim",
    init = function()
      local handlers = require("utils.lsp.handlers")
      local diagnostics = require("utils.lsp.diagnostics")

      diagnostics.setup()

      -- blink.cmp does not inject its capabilities automatically. Merge them
      -- into the base capabilities so servers advertise resolveSupport,
      -- labelDetailsSupport, insertReplaceSupport, etc.
      local capabilities =
        require("blink.cmp").get_lsp_capabilities(handlers.capabilities, true)

      -- Sets up default LSP handlers. Buffer-local setup (navic, document
      -- highlighting) lives in an `LspAttach` autocommand inside the handlers
      -- module rather than `on_attach` here, because a server-specific
      -- `on_attach` replaces the wildcard one when configs are merged.
      vim.lsp.config("*", {
        capabilities = capabilities,
      })

      local valid_servers = {}
      for _, name in ipairs(handlers.servers) do
        valid_servers[name] = true
      end

      local complete_client = function(arg)
        local matches = {}
        for _, name in ipairs(handlers.servers) do
          if name:sub(1, #arg) == arg then
            table.insert(matches, name)
          end
        end
        return matches
      end

      local function restart_server(name)
        -- Disabling stops any running clients for this server gracefully.
        vim.lsp.enable(name, false)

        local deadline = vim.uv.now() + 5000
        local function enable_when_stopped()
          local remaining = vim.lsp.get_clients({
            name = name,
            _uninitialized = true,
          })
          if #remaining == 0 then
            vim.lsp.enable(name)
            return
          end

          if vim.uv.now() >= deadline then
            for _, client in ipairs(remaining) do
              client:stop(true)
            end
            vim.defer_fn(function()
              vim.lsp.enable(name)
            end, 50)
            return
          end

          vim.defer_fn(enable_when_stopped, 50)
        end

        vim.defer_fn(enable_when_stopped, 0)
      end

      vim.api.nvim_create_user_command("LspRestart", function(info)
        local clients = info.fargs

        -- Default to restarting all active servers
        if #clients == 0 then
          local names = {}
          local seen = {}
          for _, client in ipairs(vim.lsp.get_clients()) do
            if valid_servers[client.name] and not seen[client.name] then
              seen[client.name] = true
              table.insert(names, client.name)
            end
          end
          clients = names
        end

        for _, name in ipairs(clients) do
          if not valid_servers[name] then
            vim.notify(("Invalid server name '%s'"):format(name))
          else
            restart_server(name)
          end
        end
      end, {
        desc = "Restart the given client",
        nargs = "*",
        complete = complete_client,
      })

      vim.api.nvim_create_user_command("LspLog", function()
        local log_path = vim.lsp.log.get_filename()

        if log_path and vim.fn.filereadable(log_path) == 1 then
          vim.cmd("edit " .. vim.fn.fnameescape(log_path))
        else
          vim.notify("No LSP logs found.", vim.log.levels.WARN)
        end
      end, {
        desc = "Open LSP logs",
      })
    end,
    lazy = false,
    opts = {
      ui = {
        icons = {
          package_installed = icons.check,
          package_pending = icons.download,
          package_uninstalled = icons.x_mark,
        },
      },
      keymaps = {
        toggle_server_expand = "<CR>",
        install_server = "i",
        update_server = "u",
        check_server_version = "c",
        update_all_servers = "U",
        check_outdated_servers = "C",
        uninstall_server = "X",
        cancel_installation = "<C-c>",
      },
    },
  },
  {
    "RubixDev/mason-update-all",
    cmd = "MasonUpdateAll",
    -- Use the default calling of require(MAIN).setup(opts) which in this case
    -- would call .setup({})
    config = true,
  },
}
