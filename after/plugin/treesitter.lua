local ts = require("nvim-treesitter")

ts.install({ "javascript", "typescript", "go", "c", "lua", "vimdoc" })

vim.api.nvim_create_autocmd("FileType", {
  pattern = { "javascript", "typescript", "go", "c", "lua", "help" },
  callback = function()
    vim.treesitter.start()
  end,
})
