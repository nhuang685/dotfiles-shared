local gh = require('config.pack').github

vim.pack.add { { src = gh 'catppuccin/nvim', name = 'catppuccin' } }

return {
    name = 'catppuccin-latte',
    setup = function()
        local editor_bg = '#F9F4F2'
        local tree_bg = '#ECE7E5'
        require('catppuccin').setup {
            float = {
                transparent = true,
                solid = false,
            },
            styles = {
                keywords = { 'italic' },
                functions = { 'bold' },
                loops = { 'italic' },
            },
            color_overrides = {
                latte = {
                    base = editor_bg, -- main editor background
                    mantle = tree_bg, -- common sidebar-ish background
                    crust = tree_bg,
                },
            },

            highlight_overrides = {
                latte = function(colors)
                    return {
                        -- Text editor area
                        Normal = { bg = editor_bg },
                        NormalNC = { bg = editor_bg },
                        SignColumn = { bg = editor_bg },
                        LineNr = { bg = editor_bg },
                        CursorLineNr = { bg = editor_bg },

                        -- nvim-tree file tree
                        NvimTreeNormal = { bg = tree_bg },
                        NvimTreeNormalNC = { bg = tree_bg },
                        NvimTreeEndOfBuffer = { bg = tree_bg },
                        NvimTreeWinSeparator = { bg = tree_bg, fg = tree_bg },

                        -- neo-tree file tree
                        NeoTreeNormal = { bg = tree_bg },
                        NeoTreeNormalNC = { bg = tree_bg },
                        NeoTreeEndOfBuffer = { bg = tree_bg },
                        NeoTreeWinSeparator = { bg = tree_bg, fg = tree_bg },
                    }
                end,
            },
        }
    end,
}
