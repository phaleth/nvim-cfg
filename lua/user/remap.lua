vim.g.mapleader = " "

vim.keymap.set("v", "<A-Down>", ":m '>+1<CR>gv=gv", {
  desc = "Move selected lines down",
})
vim.keymap.set("v", "<A-Up>", ":m '<-2<CR>gv=gv", {
  desc = "Move selected lines up",
})

vim.keymap.set("n", "J", "mzJ`z", {
  desc = "Join lines and keep cursor position",
})
vim.keymap.set("n", "n", "nzzzv", {
  desc = "Next search result and center",
})
vim.keymap.set("n", "N", "Nzzzv", {
  desc = "Previous search result and center",
})

vim.keymap.set("n", "<C-c>", [["+yy]], {
  desc = "Copy current line to system clipboard",
})
vim.keymap.set("v", "<C-c>", [["+y]], {
  desc = "Copy selection to system clipboard",
})

vim.keymap.set({ "n", "x" }, "<C-v>", '"+p', {
  desc = "Paste from system clipboard",
})
vim.keymap.set("i", "<C-v>", "<C-r>+", {
  desc = "Paste from system clipboard",
})

vim.keymap.set("n", "<C-x>", '"+dd', {
  desc = "Cut current line to system clipboard",
})
vim.keymap.set("i", "<C-x>", '<C-o>"+dd', {
  desc = "Cut current line to system clipboard",
})
vim.keymap.set("v", "<C-x>", '"+d', {
  desc = "Cut selection to system clipboard",
})

vim.keymap.set({ "n", "v" }, "<leader>y", [["+y]], {
  desc = "Yank selection to system clipboard",
})
vim.keymap.set("n", "<leader>Y", [["+Y]], {
  desc = "Yank line to system clipboard",
})

vim.keymap.set("i", "<leader>d", '<C-o>dd', {
  desc = "Delete current line",
})
vim.keymap.set("n", "<leader>d", [["_dd]], {
  desc = "Delete current line without yanking",
})
vim.keymap.set("x", "<leader>d", [["_d]], {
  desc = "Delete selection without yanking",
})

vim.keymap.set("n", "Q", "<nop>", {
  desc = "Disable Q",
})
vim.keymap.set("n", "<C-f>", "<cmd>silent !tmux neww tmux-sessionizer<CR>", {
  desc = "Open tmux sessionizer",
})
vim.keymap.set({ "n", "v" }, "<leader>fm", vim.lsp.buf.format, {
  desc = "Format with LSP",
})

vim.keymap.set("n", "<C-k>", "<cmd>cnext<CR>zz", {
  desc = "Next quickfix item",
})
vim.keymap.set("n", "<C-j>", "<cmd>cprev<CR>zz", {
  desc = "Previous quickfix item",
})
vim.keymap.set("n", "<leader>k", "<cmd>lnext<CR>zz", {
  desc = "Next location-list item",
})
vim.keymap.set("n", "<leader>j", "<cmd>lprev<CR>zz", {
  desc = "Previous location-list item",
})

vim.keymap.set("n", "<leader>s", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], {
  desc = "Replace word under cursor throughout file",
})
vim.keymap.set("n", "<leader>x", "<cmd>!chmod +x %<CR>", {
  silent = true,
  desc = "Make current file executable",
})

vim.keymap.set({ "n", "v" }, "<C-z>", "u", { desc = "Undo" })
vim.keymap.set("i", "<C-z>", "<C-o>u", { desc = "Undo" })

vim.keymap.set({ "n", "v" }, "<C-y>", "<C-r>", { desc = "Redo" })
vim.keymap.set("i", "<C-y>", "<C-o><C-r>", { desc = "Redo" })

vim.keymap.set("n", "<A-Up>", "ddkP", {
  desc = "Move current line up",
})
vim.keymap.set("n", "<A-Down>", "ddp", {
  desc = "Move current line down",
})

vim.keymap.set({ "n", "v" }, "gb", "<C-o>", {
  desc = "Jump to older position",
})

vim.keymap.set({ "n", "v" }, "<C-s>", vim.cmd.write, {
  desc = "Save file",
})
