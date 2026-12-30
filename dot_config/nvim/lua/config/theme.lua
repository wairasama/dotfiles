-- =====================================================
-- Catppuccin Mocha
-- =====================================================

local available, catppuccin = pcall(require, "catppuccin")

if not available then
    vim.cmd.colorscheme("default")
    return
end

catppuccin.setup({
    flavour = "mocha",

    transparent_background = true,

    term_colors = true,

    styles = {
        comments = { "italic" },
        conditionals = { "italic" },
        functions = {},
        keywords = { "bold" },
        strings = {},
        variables = {},
    },

    integrations = {
        treesitter = true,
    },
})

vim.cmd.colorscheme("catppuccin-mocha")
