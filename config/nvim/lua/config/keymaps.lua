-- Keymaps are automatically loaded on the VeryLazy event
-- Default keymaps that are always set: https://github.com/LazyVim/LazyVim/blob/main/lua/lazyvim/config/keymaps.lua
-- Add any additional keymaps here

-- VSCode-style move line with Alt+Up / Alt+Down
vim.keymap.set("n", "<M-Down>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move Down" })
vim.keymap.set("n", "<M-Up>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move Up" })
vim.keymap.set("i", "<M-Down>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move Down" })
vim.keymap.set("i", "<M-Up>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move Up" })
vim.keymap.set("v", "<M-Down>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move Down" })
vim.keymap.set("v", "<M-Up>", ":<C-u>execute \"'<,'<move '<-\" . (v:count1 + 1) . \"<cr>gv=gv\"", { desc = "Move Up" })

-- VSCode-style copy line with Ctrl+Shift+Alt+Up / Down
vim.keymap.set("n", "<C-S-M-Down>", "<cmd>t.<cr>", { desc = "Copy Line Down" })
vim.keymap.set("n", "<C-S-M-Up>", "<cmd>t.-1<cr>", { desc = "Copy Line Up" })
vim.keymap.set("v", "<C-S-M-Down>", "<cmd>'<,'>t'><cr>gv", { desc = "Copy Selection Down" })
vim.keymap.set("v", "<C-S-M-Up>", "<cmd>'<,'><t'<-1<cr>gv", { desc = "Copy Selection Up" })
