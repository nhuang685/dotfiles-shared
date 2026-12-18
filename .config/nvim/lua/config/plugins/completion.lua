local gh = require('config.pack').github

-- [[ Snippet Engine ]]

-- NOTE: You can also specify plugin using a version range for its git tag.
--  See `:help vim.version.range()` for more info
vim.pack.add { { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' } }
require('luasnip').setup {}
require('luasnip.loaders.from_snipmate').load()

-- `friendly-snippets` contains a variety of premade snippets.
--    See the README about individual language/framework/plugin snippets:
--    https://github.com/rafamadriz/friendly-snippets
--
-- vim.pack.add { gh 'rafamadriz/friendly-snippets' }
-- require('luasnip.loaders.from_vscode').lazy_load()

-- [[ Autocomplete Engine ]]
vim.pack.add { { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' } }

local icon_highlights = {}

local function get_highlight(name) return vim.api.nvim_get_hl(0, { name = name, link = false, create = false }) end

local function blend(foreground, background, amount)
    local color = 0
    for _, shift in ipairs { 16, 8, 0 } do
        local fg = bit.band(bit.rshift(foreground, shift), 255)
        local bg = bit.band(bit.rshift(background, shift), 255)
        color = color + bit.lshift(math.floor(bg * (1 - amount) + fg * amount + 0.5), shift)
    end
    return color
end

local function set_documentation_highlights()
    local editor = get_highlight 'Normal'
    local selection = get_highlight('PmenuSel').bg
    local background = get_highlight('NormalFloat').bg
    if selection and editor.bg and selection ~= editor.bg then background = blend(selection, editor.bg, 0.65) end
    local border = get_highlight('Comment').fg or get_highlight('FloatBorder').fg
    vim.api.nvim_set_hl(0, 'BlinkCmpDoc', { fg = editor.fg, bg = background })
    vim.api.nvim_set_hl(0, 'BlinkCmpDocBorder', { fg = border, bg = background })
    vim.api.nvim_set_hl(0, 'BlinkCmpDocSeparator', { fg = border, bg = background })
    icon_highlights = {}
end

local function kind_icon_highlight(ctx)
    local group = ctx.kind_hl .. 'Icon'
    if not icon_highlights[group] then
        local foreground = get_highlight(ctx.kind_hl).fg
        local background = get_highlight('BlinkCmpMenu').bg
        local tint = foreground and background and blend(foreground, background, 0.3) or background
        vim.api.nvim_set_hl(0, group, { fg = foreground, bg = tint })
        icon_highlights[group] = { { group = group, priority = 20000 } }
    end
    return icon_highlights[group]
end

set_documentation_highlights()
vim.api.nvim_create_autocmd('ColorScheme', {
    group = vim.api.nvim_create_augroup('blink-completion-highlights', { clear = true }),
    callback = set_documentation_highlights,
})

require('blink.cmp').setup {
    keymap = {
        -- 'default' (recommended) for mappings similar to built-in completions
        --   <c-y> to accept ([y]es) the completion.
        --    This will auto-import if your LSP supports it.
        --    This will expand snippets if the LSP sent a snippet.
        -- 'super-tab' for tab to accept
        -- 'enter' for enter to accept
        -- 'none' for no mappings
        --
        -- For an understanding of why the 'default' preset is recommended,
        -- you will need to read `:help ins-completion`
        --
        -- No, but seriously. Please read `:help ins-completion`, it is really good!
        --
        -- All presets have the following mappings:
        -- <tab>/<s-tab>: move to right/left of your snippet expansion
        -- <c-space>: Open menu or open docs if already open
        -- <c-n>/<c-p> or <up>/<down>: Select next/previous item
        -- <c-e>: Hide menu
        -- <c-k>: Toggle signature help
        --
        -- See `:help blink-cmp-config-keymap` for defining your own keymap
        preset = 'super-tab',

        -- For more advanced Luasnip keymaps (e.g. selecting choice nodes, expansion) see:
        --    https://github.com/L3MON4D3/LuaSnip?tab=readme-ov-file#keymaps
    },

    appearance = {
        -- 'mono' (default) for 'Nerd Font Mono' or 'normal' for 'Nerd Font'
        -- Adjusts spacing to ensure icons are aligned
        nerd_font_variant = 'mono',
        kind_icons = {
            File = '󰈚',
            Function = '󰆧',
            Keyword = '󰌋',
            Method = '󰆧',
            Snippet = '',
            Variable = '󰀫',
        },
    },

    completion = {
        -- Based on NvChad's atom_colored Blink menu.
        -- https://github.com/NvChad/ui/blob/v3.0/lua/nvchad/blink/init.lua
        menu = {
            border = 'none',
            max_height = 17,
            scrollbar = false,
            winhighlight = 'Normal:BlinkCmpMenu,CursorLine:PmenuSel,Search:None',
            draw = {
                padding = { 0, 1 },
                columns = {
                    { 'kind_icon' },
                    { 'label' },
                    { 'kind' },
                },
                components = {
                    kind_icon = {
                        text = function(ctx) return (' %s '):format(ctx.kind_icon ~= '' and ctx.kind_icon or '󰈚') end,
                        highlight = kind_icon_highlight,
                    },
                    kind = { highlight = 'BlinkCmpLabelDescription' },
                },
            },
        },
        documentation = {
            auto_show = true,
            auto_show_delay_ms = 200,
            window = {
                border = 'single',
                scrollbar = false,
                winhighlight = 'Normal:BlinkCmpDoc,FloatBorder:BlinkCmpDocBorder,EndOfBuffer:BlinkCmpDoc',
            },
        },
        ghost_text = {
            enabled = true,
        },
    },

    sources = {
        default = { 'lsp', 'path', 'snippets' },
    },

    snippets = { preset = 'luasnip' },

    -- Use Blink's prebuilt Rust matcher, with a warning if it falls back to Lua.
    fuzzy = { implementation = 'prefer_rust_with_warning' },

    -- Shows a signature help window while you type arguments for a function
    signature = { enabled = true },
}
