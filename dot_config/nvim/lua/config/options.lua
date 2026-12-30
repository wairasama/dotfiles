-- =====================================================
-- General Options
-- =====================================================

local opt = vim.opt

-- Appearance
opt.number = true
opt.relativenumber = false
opt.cursorline = true
opt.termguicolors = true
opt.signcolumn = "yes"
opt.showmode = true
opt.wrap = false

-- Indentation
opt.expandtab = true
opt.tabstop = 4
opt.shiftwidth = 4
opt.softtabstop = 4
opt.autoindent = true
opt.smartindent = true

-- Searching
opt.ignorecase = true
opt.smartcase = true
opt.hlsearch = true
opt.incsearch = true

-- Navigation
opt.scrolloff = 8
opt.sidescrolloff = 8
opt.mouse = "a"

-- Clipboard
opt.clipboard = "unnamedplus"

-- File management
opt.undofile = true

-- Window splitting
opt.splitright = true
opt.splitbelow = true

-- Responsiveness
opt.updatetime = 250
opt.timeoutlen = 500

-- Syntax highlighting
vim.cmd("syntax enable")
