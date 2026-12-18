local gh = require('config.pack').github

vim.pack.add { gh 'folke/tokyonight.nvim' }

return {
    name = 'tokyonight-storm',
    setup = function()
        require('tokyonight').setup {
            styles = {
                comments = { italic = false }, -- Disable italics in comments
            },
        }
    end,
}
