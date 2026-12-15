return {
  {
    "pmizio/typescript-tools.nvim",
    branch = "master",
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    ft = { "typescript", "typescriptreact", "typescript.tsx" },
    opts = {
      on_attach = function(_, bufnr)
        local map = function(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end

        map(
          "gD",
          "<cmd>TSToolsGoToSourceDefinition<CR>",
          "Go to source definition"
        )
        map("gR", "<cmd>TSToolsFileReferences<CR>", "Find file references")
        map(
          "<Leader>F",
          "<cmd>TSToolsAddMissingImports<CR>",
          "Add missing imports"
        )
        map(
          "<Leader>di",
          "<cmd>TSToolsRemoveUnusedImports<CR>",
          "Remove unused imports"
        )
        map("<Leader>rt", "<cmd>TSToolsRenameFile<CR>", "Rename current file")
      end,
    },
  },
}
