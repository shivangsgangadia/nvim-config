-- space bar leader key
-- vim.g.mapleader = " "

-- vim.keymap.set("n", "<leader>n", ":bn<cr>")

-- yank to clipboard
vim.keymap.set({"n", "v"}, "<leader>y", [["+y]])

-- Move code up and down
vim.keymap.set("v", "<c-down>", ":m'>+1<CR>==gv")
vim.keymap.set("v", "<c-up>", ":m'<-2<CR>==gv")

vim.keymap.set("i", "<c-down>", "<Esc>:m .+1<CR>==gi")
vim.keymap.set("i", "<c-up>", "<Esc>:m .-2<CR>==gi")

vim.keymap.set("n", "<c-down>", ":m .+1<CR>==")
vim.keymap.set("n", "<c-up>", ":m .-2<CR>==")

vim.keymap.set("n", "<leader>r", vim.lsp.buf.rename)

-- Navigate tabs
vim.keymap.set("n", "<leader>>", ":tabn<CR>==")
vim.keymap.set("n", "<leader><", ":tabp<CR>==")

-- Indent
vim.keymap.set("v", ">", ">gv")
vim.keymap.set("v", "<", "<gv")

