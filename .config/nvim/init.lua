vim.loader.enable()

require 'config.options'
require 'config.keymaps'
require 'config.autocmds'

-- Register build hooks before adding plugins.
require 'config.pack'
require 'config.plugins'

-- Additional Kickstart plugins.
-- require 'kickstart.plugins.debug'
require 'kickstart.plugins.indent_line'
require 'kickstart.plugins.lint'
require 'kickstart.plugins.autopairs'
require 'kickstart.plugins.neo-tree'
require 'kickstart.plugins.gitsigns' -- adds gitsigns recommended keymaps

-- Add local plugins in lua/custom/plugins/ and enable them here.
-- require 'custom.plugins'

if vim.g.neovide then
    vim.o.guifont = 'Cascadia Code NF:h14'
    vim.opt.linespace = 4
end
