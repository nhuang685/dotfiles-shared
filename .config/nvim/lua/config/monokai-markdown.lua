local function setup()
    -- Apply after Monokai loads so this also works with its cached highlights.
    vim.api.nvim_create_autocmd('ColorScheme', {
        group = vim.api.nvim_create_augroup('monokai-markdown', { clear = true }),
        pattern = 'monokai-pro',
        callback = function()
            if require('monokai-pro').get_config().filter ~= 'light' then return end

            -- Let fenced code inherit the surface of the editor or hover popup.
            for _, group in ipairs { '@markup.raw.block.markdown', '@markup.raw.delimiter.markdown' } do
                local highlight = vim.api.nvim_get_hl(0, { name = group, link = false })
                highlight.bg = nil
                vim.api.nvim_set_hl(0, group, highlight)
            end
        end,
    })
end

return { setup = setup }
