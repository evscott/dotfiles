local keymap = vim.keymap

keymap.set("i", "jk", "<Esc>", { desc = "Exit insert mode", noremap = true })
keymap.set("n", "<leader>nh", ":nohl<CR>", { desc = "Clear search highlights" })

keymap.set("n", "<leader>rb", function()
  vim.cmd.write()
  vim.cmd("split")
  vim.cmd("terminal bun " .. vim.fn.fnameescape(vim.fn.expand("%:p")))
end, { desc = "Run current file with Bun", noremap = true, silent = true })

vim.opt.timeoutlen = 200
keymap.set("n", "<S-Up>", ":resize +2<CR>", { desc = "Increase window height" })
keymap.set("n", "<S-Down>", ":resize -2<CR>", { desc = "Decrease window height" })
keymap.set("n", "<S-Left>", ":vertical resize -2<CR>", { desc = "Decrease window width" })
keymap.set("n", "<S-Right>", ":vertical resize +2<CR>", { desc = "Increase window width" })

keymap.set("n", "<leader>sv", "<C-w>v", { desc = "Split window vertically" }) -- split window vertically
keymap.set("n", "<leader>sh", "<C-w>s", { desc = "Split window horizontally" }) -- split window horizontally
keymap.set("n", "<leader>se", "<C-w>=", { desc = "Make splits equal size" }) -- make split windows equal width & height
keymap.set("n", "<leader>sx", "<cmd>close<CR>", { desc = "Close current split" }) -- close current split window

keymap.set("n", "<leader>to", "<cmd>tabnew<CR>", { desc = "Open new tab" }) -- open new tab
keymap.set("n", "<leader>tx", "<cmd>tabclose<CR>", { desc = "Close current tab" }) -- close current tab
keymap.set("n", "<leader>tn", "<cmd>tabn<CR>", { desc = "Go to next tab" }) --  go to next tab
keymap.set("n", "<leader>tp", "<cmd>tabp<CR>", { desc = "Go to previous tab" }) --  go to previous tab
keymap.set("n", "<leader>tf", "<cmd>tabnew %<CR>", { desc = "Open current buffer in new tab" }) --  move current buffer to new tab

keymap.set('n', '<leader>wc', '<C-w>c', { noremap = true, silent = true })
