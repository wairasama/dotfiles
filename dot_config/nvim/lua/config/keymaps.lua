-- =====================================================
-- Keyboard Shortcuts
-- =====================================================

local map = vim.keymap.set

-- Save and quit
map("n", "<leader>w", "<cmd>write<CR>",
    { desc = "Save file" })

map("n", "<leader>q", "<cmd>quit<CR>",
    { desc = "Quit window" })

-- File explorer
map("n", "<leader>e", "<cmd>Explore<CR>",
    { desc = "Open file explorer" })

-- Clear search highlighting
map("n", "<Esc>", "<cmd>nohlsearch<CR>",
    { desc = "Clear search" })

-- Window navigation
map("n", "<C-h>", "<C-w>h")
map("n", "<C-j>", "<C-w>j")
map("n", "<C-k>", "<C-w>k")
map("n", "<C-l>", "<C-w>l")

-- Split windows
map("n", "<leader>sv", "<cmd>vsplit<CR>",
    { desc = "Vertical split" })

map("n", "<leader>sh", "<cmd>split<CR>",
    { desc = "Horizontal split" })

-- Toggle relative line numbers
map("n", "<leader>rn", function()
    vim.opt.relativenumber = not vim.opt.relativenumber:get()
end, { desc = "Toggle relative numbers" })

-- Maintain selection while indenting
map("v", "<", "<gv")
map("v", ">", ">gv")
