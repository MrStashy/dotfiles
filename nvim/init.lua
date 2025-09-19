require("user/options")
require("user/keymaps")
require("user/lazy")

local opts = { noremap = true, silent = true }

-- Delete motions
vim.api.nvim_set_keymap("n", "dd", '"_dd', opts)
vim.api.nvim_set_keymap("n", "D", '"_D', opts)
vim.api.nvim_set_keymap("n", "x", '"_x', opts)

-- Change motions
vim.api.nvim_set_keymap("n", "cc", '"_cc', opts)
vim.api.nvim_set_keymap("n", "c", '"_c', opts)

vim.keymap.set("n", "<Leader>d", "<cmd>lua vim.diagnostic.open_float()<CR>")
vim.keymap.set("n", "gd", ":Telescope lsp_definitions<CR>")
vim.keymap.set("n", "ga", "<cmd>lua vim.lsp.buf.code_action()<CR>")
vim.keymap.set("n", "gi", ":Telescope lsp_implementations<CR>")
vim.keymap.set("n", "gr", ":Telescope lsp_references<CR>")
vim.keymap.set("n", "<Leader>lr", ":LspRestart<CR>", { silent = true })
vim.keymap.set("n", "K", "<cmd>lua vim.lsp.buf.hover()<CR>")
vim.keymap.set("n", "<Leader>rn", "<cmd>lua vim.lsp.buf.rename()<CR>")

vim.o.foldmethod = "expr"
vim.o.foldexpr = "nvim_treesitter#foldexpr()" -- if using treesitter
vim.o.foldlevel = 99 -- start with all folds open
