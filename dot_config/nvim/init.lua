-- =====================================================
-- Neovim — Main Configuration
-- =====================================================

-- Leader keys
vim.g.mapleader = " "
vim.g.maplocalleader = " "

-- Load configuration modules
require("config.options")
require("config.keymaps")
require("config.plugins")
require("config.theme")
