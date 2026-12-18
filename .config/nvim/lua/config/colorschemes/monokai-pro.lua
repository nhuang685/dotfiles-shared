local gh = require('config.pack').github

vim.pack.add { gh 'loctvl842/monokai-pro.nvim' }

return {
    name = 'monokai-pro-light',
    setup = function()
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
    end,
}
