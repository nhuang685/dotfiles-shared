local gh = require('config.pack').github

vim.pack.add { gh 'loctvl842/monokai-pro.nvim' }

return {
    name = 'monokai-pro-light',
    setup = function()
        require('config.monokai-markdown').setup()

        -- The plugin's light palette matches the base colors in Monokai Pro Light.json (VS Code 2.0.18).
        require('monokai-pro').setup {
            filter = 'light',
            inc_search = 'underline',
            override_scheme = function()
                return {
                    -- Composite the VS Code alpha colors over the surface where they appear.
                    editor = {
                        lineHighlightBackground = '#f0eae9',
                        selectionBackground = '#e5e0de',
                        findMatchBackground = '#dbd5d4',
                        findMatchHighlightBackground = '#dbd5d4',
                        foldBackground = '#f0eae9',
                        wordHighlightBackground = '#dbd5d4',
                        wordHighlightStrongBackground = '#dbd5d4',
                    },
                    editorHoverWidget = { background = '#fefaf9', border = '#e0dad9' },
                    editorSuggestWidget = {
                        background = '#fefaf9',
                        border = '#e0dad9',
                        foreground = '#706b6e',
                        selectedBackground = '#ede7e5',
                    },
                    sideBar = { foreground = '#706b6e' },
                    statusBar = {
                        background = '#ede7e5',
                        foreground = '#918c8e',
                        activeForeground = '#918c8e',
                    },
                    tab = {
                        activeForeground = '#e14775',
                        activeBorder = '#e14775',
                        inactiveBackground = '#faf4f2',
                        inactiveForeground = '#918c8e',
                    },
                }
            end,
            override = function(scheme)
                local palette = scheme.base
                local keyword = { fg = palette.red, italic = true }
                local declaration = { fg = palette.cyan, italic = true }
                local highlights = {
                    Keyword = keyword,
                    Statement = keyword,
                    Conditional = keyword,
                    Repeat = keyword,
                    Exception = keyword,
                    Include = keyword,
                    Operator = keyword,
                    StorageClass = keyword,
                    PreProc = keyword,
                    Define = keyword,
                    PreCondit = keyword,
                    Structure = declaration,
                    Typedef = declaration,
                    Function = { fg = palette.green, bold = true },
                    Macro = { fg = palette.cyan, bold = true },
                    Type = { fg = palette.cyan },
                    Delimiter = { fg = palette.dimmed2 },

                    ['@keyword'] = { link = 'Keyword' },
                    ['@keyword.function'] = declaration,
                    ['@keyword.function.go'] = declaration,
                    ['@keyword.function.lua'] = declaration,
                    ['@keyword.type'] = declaration,
                    ['@function.macro'] = { link = 'Macro' },
                    ['@function.macro.latex'] = { link = 'Macro' },
                    ['@constructor'] = { link = 'Function' },
                    ['@variable.parameter'] = { fg = palette.blue, italic = true },
                    ['@variable.builtin'] = { fg = palette.dimmed1, italic = true },

                    ['@lsp.type.keyword'] = { link = 'Keyword' },
                    ['@lsp.type.function'] = { link = 'Function' },
                    ['@lsp.type.method'] = { link = 'Function' },
                    ['@lsp.type.macro'] = { link = 'Macro' },
                    ['@lsp.type.parameter'] = { link = '@variable.parameter' },
                    ['@lsp.type.type'] = { link = 'Type' },
                    ['@lsp.type.class'] = { link = 'Type' },

                    Cursor = { bg = scheme.editor.foreground, fg = scheme.editor.background },
                    NormalFloat = { bg = scheme.editorHoverWidget.background, fg = scheme.editor.foreground },
                    FloatBorder = { bg = scheme.editorHoverWidget.background, fg = scheme.editorHoverWidget.border },
                    LspInlayHint = { bg = palette.dimmed5, fg = palette.dimmed2 },
                    PmenuSel = { bg = scheme.editorSuggestWidget.selectedBackground, fg = scheme.editor.foreground },
                    TabLine = { bg = scheme.tab.inactiveBackground, fg = scheme.tab.inactiveForeground },
                }

                -- The base theme sets some subgroups directly, including language-specific captures.
                for _, group in ipairs {
                    '@keyword.conditional',
                    '@keyword.coroutine',
                    '@keyword.debug',
                    '@keyword.directive',
                    '@keyword.directive.define',
                    '@keyword.exception',
                    '@keyword.import',
                    '@keyword.modifier',
                    '@keyword.operator',
                    '@keyword.repeat',
                    '@keyword.return',
                    '@keyword.storage',
                    '@keyword.cpp',
                    '@keyword.dockerfile',
                    '@keyword.lua',
                    '@keyword.scss',
                } do
                    highlights[group] = { link = 'Keyword' }
                end
                for _, group in ipairs {
                    '@function',
                    '@function.builtin',
                    '@function.builtin.lua',
                    '@function.call',
                    '@function.call.bash',
                    '@function.method',
                    '@function.method.call',
                    '@function.scss',
                } do
                    highlights[group] = { link = 'Function' }
                end

                -- Match VS Code diagnostic colors for text and underlines.
                for severity, color in pairs {
                    Error = palette.red,
                    Warn = palette.blue,
                    Info = palette.cyan,
                    Hint = palette.magenta,
                } do
                    highlights['Diagnostic' .. severity] = { fg = color }
                    highlights['DiagnosticUnderline' .. severity] = { undercurl = true, sp = color }
                end
                return highlights
            end,
        }
    end,
}
