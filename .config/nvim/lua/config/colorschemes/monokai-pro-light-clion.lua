local gh = require('config.pack').github

vim.pack.add { gh 'loctvl842/monokai-pro.nvim' }

return {
    name = 'monokai-pro-light',
    setup = function()
        require('config.monokai-markdown').setup()

        -- CLion 2026.3, Monokai Pro 2.2.5, with _@user_Monokai Pro Light.icls overrides.
        require('monokai-pro').setup {
            filter = 'light',
            styles = { type = { italic = false } },
            override_palette = function()
                return {
                    background = '#faf4f2',
                    text = '#29242a',
                    dark1 = '#ede7e5',
                    dark2 = '#d3cdcc',
                    dimmed1 = '#706b6e',
                    dimmed2 = '#918c8e',
                    dimmed3 = '#a59fa0',
                    dimmed4 = '#bfb9ba',
                    dimmed5 = '#d3cdcc',
                    accent1 = '#e14775',
                    accent2 = '#e16032',
                    accent3 = '#cc7a0a',
                    accent4 = '#269d69',
                    accent5 = '#1c8ca8',
                    accent6 = '#7058be',
                }
            end,
            override_scheme = function()
                return {
                    editor = {
                        lineHighlightBackground = '#f0eae9',
                        selectionBackground = '#e1dbda',
                        findMatchBackground = '#bfb9ba',
                        findMatchHighlightBackground = '#ede7e5',
                        foldBackground = '#ede7e5',
                        wordHighlightBackground = '#ede7e5',
                    },
                    editorHoverWidget = { background = '#fefaf9', border = '#d3cdcc' },
                    editorSuggestWidget = {
                        background = '#fefaf9',
                        border = '#d3cdcc',
                        foreground = '#706b6e',
                        highlightForeground = '#e14775',
                        selectedBackground = '#e4e0e0',
                    },
                    editorInlayHint = { background = '#ede7e5', foreground = '#a59fa0' },
                    sideBar = { foreground = '#706b6e' },
                    statusBar = { background = '#e0dad9', foreground = '#a59fa0', activeForeground = '#a59fa0' },
                    tab = {
                        activeForeground = '#e14775',
                        activeBorder = '#e14775',
                        inactiveBackground = '#faf4f2',
                        inactiveForeground = '#918c8e',
                    },
                    diffEditor = {
                        insertedLineBackground = '#dae7de',
                        removedLineBackground = '#f6dadf',
                        modifiedLineBackground = '#f6ded5',
                    },
                }
            end,
            override = function(scheme)
                local palette = scheme.base
                local keyword = { fg = palette.red, italic = true }
                local highlights = {
                    Keyword = keyword,
                    Statement = keyword,
                    Conditional = keyword,
                    Repeat = keyword,
                    Exception = keyword,
                    Include = keyword,
                    StorageClass = keyword,
                    Function = { fg = palette.green, bold = true },
                    Type = { fg = palette.cyan },
                    Delimiter = { fg = palette.dimmed2 },
                    Macro = { fg = palette.magenta },

                    ClionRustMacro = { fg = '#dd6718', bold = true },
                    ClionOverloadedOperator = { fg = '#008080', bold = true },
                    ClionNamespace = { fg = palette.magenta },
                    ClionField = { fg = palette.blue },
                    ['@punctuation.bracket.cpp'] = { link = 'Delimiter' },
                    ['@punctuation.delimiter.cpp'] = { link = 'Delimiter' },
                    ['@punctuation.delimiter.scope.cpp'] = { fg = palette.white },
                    ['@punctuation.bracket.template.cpp'] = { fg = palette.red },
                    ['@lsp.type.bracket.cpp'] = { fg = palette.red },
                    ['@lsp.typemod.variable.functionScope.cpp'] = { fg = palette.white },
                    ['@type.builtin.rust'] = { fg = palette.magenta },
                    ['@variable.parameter'] = { fg = palette.blue, italic = true },
                    ['@variable.builtin'] = { fg = palette.dimmed1, italic = true },
                    ['@lsp.type.parameter'] = { link = '@variable.parameter' },
                    ['@lsp.type.class'] = { link = 'Type' },

                    Cursor = { bg = scheme.editor.foreground, fg = scheme.editor.background },
                    NormalFloat = { bg = scheme.editorHoverWidget.background, fg = scheme.editor.foreground },
                    FloatBorder = { bg = scheme.editorHoverWidget.background, fg = scheme.editorHoverWidget.border },
                    LspInlayHint = { bg = scheme.editorInlayHint.background, fg = scheme.editorInlayHint.foreground },
                    IncSearch = { bg = scheme.editor.findMatchBackground, fg = scheme.editor.foreground },
                    Visual = { bg = scheme.editor.selectionBackground, fg = scheme.editor.foreground },
                }

                for target, groups in pairs {
                    Keyword = {
                        '@type.builtin.cpp',
                        '@boolean.cpp',
                        '@constant.builtin.cpp',
                        '@lsp.type.builtinType.cpp',
                        '@lsp.type.boolean.cpp',
                        '@keyword',
                        '@keyword.conditional',
                        '@keyword.coroutine',
                        '@keyword.cpp',
                        '@keyword.debug',
                        '@keyword.directive',
                        '@keyword.directive.define',
                        '@keyword.dockerfile',
                        '@keyword.exception',
                        '@keyword.function',
                        '@keyword.function.go',
                        '@keyword.function.lua',
                        '@keyword.import',
                        '@keyword.lua',
                        '@keyword.modifier',
                        '@keyword.operator',
                        '@keyword.repeat',
                        '@keyword.return',
                        '@keyword.scss',
                        '@keyword.storage',
                        '@keyword.type',
                        '@lsp.type.keyword',
                    },
                    Function = {
                        '@function',
                        '@function.builtin',
                        '@function.builtin.lua',
                        '@function.call',
                        '@function.call.bash',
                        '@function.method',
                        '@function.method.call',
                        '@function.scss',
                        '@lsp.type.function',
                        '@lsp.type.method',
                    },
                    ClionRustMacro = {
                        '@function.macro.rust',
                        '@lsp.type.macro.rust',
                        '@lsp.typemod.macro.defaultLibrary.rust',
                    },
                    Type = {
                        '@type.cpp',
                        '@type.definition.cpp',
                        '@lsp.type.type.cpp',
                        '@lsp.type.typeAlias.cpp',
                        '@lsp.typemod.type.defaultLibrary.cpp',
                        '@lsp.typemod.typeAlias.defaultLibrary.cpp',
                        '@lsp.typemod.class.defaultLibrary.cpp',
                        '@lsp.typemod.struct.defaultLibrary.cpp',
                    },
                    ClionNamespace = {
                        '@module.cpp',
                        '@namespace.cpp',
                        '@lsp.type.namespace.cpp',
                        '@lsp.typemod.variable.globalScope.cpp',
                        '@lsp.typemod.variable.defaultLibrary.cpp',
                    },
                    ClionField = { '@variable.member.cpp', '@property.cpp', '@lsp.type.property.cpp' },
                    ClionOverloadedOperator = {
                        '@punctuation.bracket.construct.cpp',
                        '@lsp.typemod.operator.userDefined.cpp',
                        '@lsp.typemod.operator.declaration.cpp',
                        '@lsp.typemod.operator.definition.cpp',
                    },
                } do
                    for _, group in ipairs(groups) do
                        highlights[group] = { link = target }
                    end
                end
                return highlights
            end,
        }
    end,
}
