local gh = require('config.pack').github

-- [[ Installing and Configuring Plugins ]]
--
-- To install a plugin simply call `vim.pack.add` with its git url.
-- This will download the default branch of the plugin, which will usually be `main` or `master`
-- You can also have more advanced specs, which we will talk about later.
--
-- For most plugins its not enough to install them, you also need to call their `.setup()` to start them.
--
-- For example, lets say we want to install `guess-indent.nvim` - a plugin for
-- automatically detecting and setting the indentation.
--
-- We first install it from https://github.com/NMAC427/guess-indent.nvim
-- and then call its `setup()` function to start it with default settings.
vim.pack.add { gh 'NMAC427/guess-indent.nvim' }
require('guess-indent').setup {}

-- Because lua is a real programming language, you can also have some logic to your installation -
-- like only installing a plugin if a condition is met.
--
-- Here we only install `nvim-web-devicons` (which adds pretty icons) if we have a Nerd Font,
-- since otherwise the icons won't display properly.
if vim.g.have_nerd_font then vim.pack.add { gh 'nvim-tree/nvim-web-devicons' } end

-- Here is a more advanced configuration example that passes options to `gitsigns.nvim`
--
-- See `:help gitsigns` to understand what each configuration key does.
-- Adds git related signs to the gutter, as well as utilities for managing changes
vim.pack.add { gh 'lewis6991/gitsigns.nvim' }
require('gitsigns').setup {
    signs = {
        add = { text = '+' }, ---@diagnostic disable-line: missing-fields
        change = { text = '~' }, ---@diagnostic disable-line: missing-fields
        delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
        topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
        changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
    },
}

-- Useful plugin to show you pending keybinds.
vim.pack.add { gh 'folke/which-key.nvim' }
require('which-key').setup {
    -- Delay between pressing a key and opening which-key (milliseconds)
    delay = 0,
    icons = { mappings = vim.g.have_nerd_font },
    -- Document existing key chains
    spec = {
        { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
        { '<leader>t', group = '[T]oggle' },
        { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } }, -- Enable gitsigns recommended keymaps first
        { 'gr', group = 'LSP Actions', mode = { 'n' } },
        { '<leader>r', group = 'I[r]on.nvim actions', mode = { 'n' } },
    },
}

-- [[ Colorscheme ]]
-- You can easily change to a different colorscheme.
-- Change the name of the colorscheme plugin below, and then
-- change the command under that to load whatever the name of that colorscheme is.
--
-- If you want to see what colorschemes are already installed, you can use `:Telescope colorscheme`.
-- vim.pack.add { gh 'folke/tokyonight.nvim' }
-- vim.pack.add { gh 'EdenEast/nightfox.nvim' }
vim.pack.add { { src = 'https://github.com/catppuccin/nvim', name = 'catppuccin' } }
vim.pack.add { gh 'nvim-lualine/lualine.nvim' }
-- vim.pack.add { gh 'neanias/everforest-nvim' }
vim.pack.add { gh 'loctvl842/monokai-pro.nvim' }
---@diagnostic disable-next-line: missing-fields
-- require('tokyonight').setup {
--   styles = {
--     comments = { italic = false }, -- Disable italics in comments
--   },
-- }
-- require('nightfox').setup {
--   styles = {
--     comments = 'italic',
--     functions = 'bold',
--     keywords = 'italic',
--   },
-- }
-- local editor_bg = '#F9F4F2'
-- local tree_bg = '#ECE7E5'
-- require('catppuccin').setup {
-- float = {
--   transparent = true,
--   solid = false,
-- },
-- styles = {
--   keywords = { 'italic' },
--   functions = { 'bold' },
--   loops = { 'italic' },
-- },
-- color_overrides = {
--   latte = {
--     base = editor_bg, -- main editor background
--     mantle = tree_bg, -- common sidebar-ish background
--     crust = tree_bg,
--   },
-- },
--
-- highlight_overrides = {
--   latte = function(colors)
--     return {
--       -- Text editor area
--       Normal = { bg = editor_bg },
--       NormalNC = { bg = editor_bg },
--       SignColumn = { bg = editor_bg },
--       LineNr = { bg = editor_bg },
--       CursorLineNr = { bg = editor_bg },
--
--       -- nvim-tree file tree
--       NvimTreeNormal = { bg = tree_bg },
--       NvimTreeNormalNC = { bg = tree_bg },
--       NvimTreeEndOfBuffer = { bg = tree_bg },
--       NvimTreeWinSeparator = { bg = tree_bg, fg = tree_bg },
--
--       -- neo-tree file tree
--       NeoTreeNormal = { bg = tree_bg },
--       NeoTreeNormalNC = { bg = tree_bg },
--       NeoTreeEndOfBuffer = { bg = tree_bg },
--       NeoTreeWinSeparator = { bg = tree_bg, fg = tree_bg },
--     }
--   end,
-- },
-- }
require('monokai-pro').setup {
    filter = 'light',
    styles = {
        keyword = { italic = true },
        type = { italic = false },
    },
    override = function(scheme)
        local unused = {
            fg = scheme.base.dimmed3,
            italic = true,
        }
        return {
            -- Tree-sitter function groups
            ['@function'] = { fg = scheme.base.green, bold = true },
            ['@function.call'] = { fg = scheme.base.green, bold = true },
            ['@function.method'] = { fg = scheme.base.green, bold = true },
            ['@function.method.call'] = { fg = scheme.base.green, bold = true },
            ['@function.builtin'] = { fg = scheme.base.green, bold = true },
            ['@function.macro'] = { fg = scheme.base.green, bold = true },
            ['@keyword.repeat'] = { fg = scheme.base.red, italic = true },
            ['@keyword.repeat.cpp'] = { fg = scheme.base.red, italic = true },
            ['@keyword.conditional'] = { fg = scheme.base.red, italic = true },
            ['@keyword.conditional.cpp'] = { fg = scheme.base.red, italic = true },
            ['@keyword.return'] = { fg = scheme.base.red, italic = true },
            ['@keyword.return.cpp'] = { fg = scheme.base.red, italic = true },
            ['@keyword.operator'] = { fg = scheme.base.red, italic = true },
            ['@keyword.operator.cpp'] = { fg = scheme.base.red, italic = true },
            ['@keyword.function.lua'] = { fg = scheme.base.red, italic = true },
            ['@keyword.import'] = { fg = scheme.base.red, italic = true },
            ['@keyword.import.python'] = { fg = scheme.base.red, italic = true },
            ['@lsp.typemod.variable.defaultLibrary.cpp'] = { fg = scheme.base.white },
            -- ['@lsp.typemod.variable.mutable.rust'] = { underline = true },
            ['@lsp.mod.mutable'] = { underline = true },

            -- Legacy Vim syntax groups, useful as fallback
            Function = { fg = scheme.base.green, bold = true },
            NormalFloat = {
                bg = scheme.base.black,
                fg = scheme.editor.foreground,
            },

            FloatBorder = {
                bg = scheme.editor.background,
                fg = scheme.base.dimmed3,
            },
            LspInlayHint = {
                bg = scheme.base.black,
            },
            -- Neovim diagnostic highlight for unused / unnecessary code
            DiagnosticUnnecessary = unused,
            -- LSP semantic token unused modifiers, useful with clangd if emitted
            ['@lsp.mod.unused'] = unused,
            ['@lsp.mod.unused.cpp'] = unused,

            -- More specific semantic-token forms
            ['@lsp.typemod.variable.unused'] = unused,
            ['@lsp.typemod.variable.unused.cpp'] = unused,
            ['@lsp.typemod.parameter.unused'] = unused,
            ['@lsp.typemod.parameter.unused.cpp'] = unused,
        }
    end,
}
require('lualine').setup {
    options = {
        theme = 'auto',
    },
}

-- Load the colorscheme here.
-- Like many other themes, this one has different styles, and you could load
-- any other, such as 'tokyonight-storm', 'tokyonight-moon', or 'tokyonight-day'.
-- vim.cmd.colorscheme 'catppuccin-latte'
vim.cmd.colorscheme 'monokai-pro-light'
-- vim.cmd.colorscheme 'dawnfox'
-- vim.cmd.colorscheme 'everforest'

-- Highlight todo, notes, etc in comments
vim.pack.add { gh 'folke/todo-comments.nvim' }
require('todo-comments').setup { signs = false }

-- [[ mini.nvim ]]
--  A collection of various small independent plugins/modules
vim.pack.add { gh 'nvim-mini/mini.nvim' }

-- Better Around/Inside textobjects
--
-- Examples:
--  - va)  - [V]isually select [A]round [)]paren
--  - yiiq - [Y]ank [I]nside [I]+1 [Q]uote
--  - ci'  - [C]hange [I]nside [']quote
require('mini.ai').setup {
    -- NOTE: Avoid conflicts with the built-in incremental selection mappings on Neovim>=0.12 (see `:help treesitter-incremental-selection`)
    mappings = {
        around_next = 'aa',
        inside_next = 'ii',
    },
    n_lines = 500,
}

-- Add/delete/replace surroundings (brackets, quotes, etc.)
--
-- - saiw) - [S]urround [A]dd [I]nner [W]ord [)]Paren
-- - sd'   - [S]urround [D]elete [']quotes
-- - sr)'  - [S]urround [R]eplace [)] [']
require('mini.surround').setup()

require('mini.tabline').setup()
require('mini.comment').setup()

require('mini.bufremove').setup()
vim.keymap.set('n', '<leader>bu', function()
    local buf = vim.api.nvim_get_current_buf()
    local ok = require('mini.bufremove').unshow(buf)

    if ok then vim.bo[buf].buflisted = false end
end, { desc = 'Unshow and unlist current buffer' })

vim.keymap.set('n', '<leader>wf', function()
    vim.wo.winfixbuf = not vim.wo.winfixbuf
    vim.notify('winfixbuf: ' .. tostring(vim.wo.winfixbuf))
end, { desc = 'Toggle winfixbuf' })

-- Simple and easy statusline.
--  You could remove this setup call if you don't like it,
--  and try some other statusline plugin
local statusline = require 'mini.statusline'
-- Set `use_icons` to true if you have a Nerd Font
statusline.setup { use_icons = vim.g.have_nerd_font }

-- You can configure sections in the statusline by overriding their
-- default behavior. For example, here we set the section for
-- cursor location to LINE:COLUMN
---@diagnostic disable-next-line: duplicate-set-field
statusline.section_location = function() return '%2l:%-2v' end

-- ... and there is more!
--  Check out: https://github.com/nvim-mini/mini.nvim
