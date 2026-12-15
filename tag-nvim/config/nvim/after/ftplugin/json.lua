vim.opt_local.tabstop = 2
vim.opt_local.shiftwidth = 2
vim.opt_local.foldlevel = 3
vim.keymap.set(
  "n",
  "<leader>rp",
  "<cmd>%! jq .<CR>",
  { desc = "Prettify Buffer", buffer = true }
)
vim.keymap.set(
  "n",
  "<leader>rm",
  "<cmd>%! jq --compact-output .<CR>",
  { desc = "Minify Buffer", buffer = true }
)
