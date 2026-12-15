-- DOCS: Copilot setup (native Copilot Language Server via after/lsp/copilot_ls.lua)
--
-- Completion is provided by blink-copilot from the copilot_ls LSP client.
-- NES is toggled via `copilot_nes` in globals.settings.
-- Disabling it only removes the NES plugin and keymaps; completion still works.

local settings = require("globals.settings")

return {
  {
    "copilotlsp-nvim/copilot-lsp",
    enabled = settings.copilot_nes,
    -- Load at startup so its lsp/copilot_ls.lua config (handlers + NES on_init)
    -- is available before init.lua enables the servers.
    lazy = false,
    init = function()
      if not settings.copilot_nes then
        return
      end

      vim.g.copilot_nes_debounce = 500

      -- Normal-mode Tab: jump to/accept NES, otherwise fall back to <C-i>.
      vim.keymap.set("n", "<Tab>", function()
        local bufnr = vim.api.nvim_get_current_buf()
        if vim.b[bufnr].nes_state then
          local nes = require("copilot-lsp.nes")
          local _ = nes.walk_cursor_start_edit()
            or (nes.apply_pending_nes() and nes.walk_cursor_end_edit())
          return nil
        end
        return "<C-i>"
      end, { desc = "Accept Copilot NES suggestion", expr = true })
    end,
  },
}
