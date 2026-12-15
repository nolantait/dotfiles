-- DOCS: Briefly highlights the yanked text to give some visual feedback

return function()
  vim.hl.hl_op({
    higroup = "Visual",
    timeout = 200,
  })
end
