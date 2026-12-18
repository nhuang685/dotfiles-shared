local gh = require('config.pack').github

vim.pack.add { gh 'EdenEast/nightfox.nvim' }

return {
    name = 'dawnfox',
    setup = function()
        require('nightfox').setup {
            styles = {
                comments = 'italic',
                functions = 'bold',
                keywords = 'italic',
            },
        }
    end,
}
