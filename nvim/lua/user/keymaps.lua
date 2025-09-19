vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.keymap.set("v", "<", "<gv")
vim.keymap.set("v", ">", ">gv")

vim.keymap.set("n", "<leader>bd", ":bd<CR>", { desc = "Close current buffer" })
vim.keymap.set("v", "p", '"_dP')

vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Go to definition" })
