local gh = require('config.pack').github

vim.pack.add { gh 'uga-rosa/ccc.nvim' }
require('ccc').setup {
    highlighter = {
        auto_enable = true,
        lsp = true,
    },
}

vim.api.nvim_create_user_command('M', function(opts)
    local file = vim.api.nvim_buf_get_name(0)
    local start = vim.fn.fnamemodify(file, ':h')

    local makefile = vim.fs.find('Makefile', {
        path = start,
        upward = true,
    })[1]

    if not makefile then
        vim.notify('No Makefile found', vim.log.levels.ERROR)
        return
    end

    local root = vim.fn.fnamemodify(makefile, ':h')

    vim.cmd('lcd ' .. vim.fn.fnameescape(root))
    vim.cmd.compiler 'make'
    vim.opt_local.makeprg = 'bear --append -- make'

    vim.cmd('make ' .. opts.args)
end, { nargs = '*' })

vim.pack.add { gh 'danymat/neogen' }
require('neogen').setup {
    enabled = true,
    imput_after_comment = true,
}
