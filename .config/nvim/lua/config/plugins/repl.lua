local gh = require('config.pack').github

-- image.nvim setup
vim.pack.add { gh '3rd/image.nvim' }
require('image').setup {
    processor = 'magick_cli',
    backend = 'kitty', -- Kitty will provide the best experience, but you need a compatible terminal
    integrations = {}, -- do whatever you want with image.nvim's integrations
    max_width = 100, -- tweak to preference
    max_height = 20, -- ^
    max_height_window_percentage = math.huge, -- this is necessary for a good experience
    max_width_window_percentage = math.huge,
    window_overlap_clear_enabled = true,
    window_overlap_clear_ft_ignore = { 'cmp_menu', 'cmp_docs', '' },
}

-- -- molten.nvim setup
-- init
vim.g.molten_image_provider = 'image.nvim'
vim.g.molten_output_win_max_height = 20

-- build hook
vim.api.nvim_create_autocmd('PackChanged', {
    callback = function(ev)
        if ev.data.spec.name == 'molten-nvim' and (ev.data.kind == 'install' or ev.data.kind == 'update') then
            if not ev.data.active then vim.cmd.packadd 'molten-nvim' end

            vim.cmd.UpdateRemotePlugins()
        end
    end,
})

vim.pack.add { { src = gh 'benlubas/molten-nvim', version = vim.version.range '^1.0.0' } }

local function molten_run_percent_cell()
    local bufnr = 0
    local cursor_line = vim.api.nvim_win_get_cursor(0)[1]
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

    -- Find previous # %% marker
    local start_line = 1
    for i = cursor_line, 1, -1 do
        if lines[i]:match '^%s*#%s*%%%%' then
            start_line = i + 1
            break
        end
    end

    -- Find next # %% marker
    local end_line = #lines
    for i = cursor_line + 1, #lines do
        if lines[i]:match '^%s*#%s*%%%%' then
            end_line = i - 1
            break
        end
    end

    -- Ignore empty cell
    if start_line > end_line then return end

    vim.fn.MoltenEvaluateRange(start_line, end_line)
end

vim.keymap.set('n', '<leader>rb', molten_run_percent_cell, { desc = 'Run # %% cell' })

local function molten_run_percent_cell_and_next()
    local bufnr = 0
    local cursor_line = vim.api.nvim_win_get_cursor(0)[1]
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

    local start_line = 1
    for i = cursor_line, 1, -1 do
        if lines[i]:match '^%s*#%s*%%%%' then
            start_line = i + 1
            break
        end
    end

    local end_line = #lines
    local next_marker = nil

    for i = cursor_line + 1, #lines do
        if lines[i]:match '^%s*#%s*%%%%' then
            end_line = i - 1
            next_marker = i
            break
        end
    end

    if start_line <= end_line then vim.fn.MoltenEvaluateRange(start_line, end_line) end

    if next_marker then vim.api.nvim_win_set_cursor(0, { next_marker + 1, 0 }) end
end

vim.keymap.set('n', '<leader>rn', molten_run_percent_cell_and_next, { desc = 'Run # %% cell and next' })

local function molten_run_until()
    local bufnr = 0
    local cursor_line = vim.api.nvim_win_get_cursor(0)[1]
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)

    local start_line = 1

    -- Find next # %% marker
    local end_line = #lines
    for i = cursor_line + 1, #lines do
        if lines[i]:match '^%s*#%s*%%%%' then
            end_line = i - 1
            break
        end
    end

    -- Ignore empty cell
    if start_line > end_line then return end

    vim.fn.MoltenEvaluateRange(start_line, end_line)
end

vim.keymap.set('n', '<leader>ru', molten_run_until, { desc = ' Run from start until end of # %% block ' })
vim.keymap.set('n', '<leader>rd', '<cmd>MoltenDelete<cr>')

-- iron.nvim setup
vim.pack.add { gh 'Vigemus/iron.nvim' }
local iron = require 'iron.core'
local view = require 'iron.view'
local common = require 'iron.fts.common'

iron.setup {
    config = {
        -- Whether a repl should be discarded or not
        scratch_repl = true,
        -- Your repl definitions come here
        repl_definition = {
            sh = {
                -- Can be a table or a function that
                -- returns a table (see below)
                command = { 'zsh' },
            },
            python = {
                command = { 'uv', 'run', 'ipython', '--no-autoindent' },
                -- command = { 'uv', 'run', 'bpython' },
                format = common.bracketed_paste_python,
                block_dividers = { '# %%', '#%%' },
                env = { PYTHON_BASIC_REPL = '1' }, --this is needed for python3.13 and up.
            },
        },
        -- set the file type of the newly created repl to ft
        -- bufnr is the buffer id of the REPL and ft is the filetype of the
        -- language being used for the REPL.
        repl_filetype = function(bufnr, ft)
            return ft
            -- or return a string name such as the following
            -- return "iron"
        end,
        -- Send selections to the DAP repl if an nvim-dap session is running.
        dap_integration = true,
        -- How the repl window will be displayed
        -- See below for more information
        repl_open_cmd = view.split.vertical.rightbelow(50),

        -- repl_open_cmd can also be an array-style table so that multiple
        -- repl_open_commands can be given.
        -- When repl_open_cmd is given as a table, the first command given will
        -- be the command that `IronRepl` initially toggles.
        -- Moreover, when repl_open_cmd is a table, each key will automatically
        -- be available as a keymap (see `keymaps` below) with the names
        -- toggle_repl_with_cmd_1, ..., toggle_repl_with_cmd_k
        -- For example,
        --
        -- repl_open_cmd = {
        --   view.split.vertical.rightbelow("%40"), -- cmd_1: open a repl to the right
        --   view.split.rightbelow("%25")  -- cmd_2: open a repl below
        -- }
    },
    -- Iron doesn't set keymaps by default anymore.
    -- You can set them here or manually add keymaps to the functions in iron.core
    keymaps = {
        toggle_repl = '<space>rv', -- toggles the repl open and closed.
        -- If repl_open_command is a table as above, then the following keymaps are
        -- available
        -- toggle_repl_with_cmd_1 = "<space>rv",
        -- toggle_repl_with_cmd_2 = "<space>rh",
        restart_repl = '<space>rR', -- calls `IronRestart` to restart the repl
        send_motion = '<space>rsc',
        visual_send = '<space>rsc',
        send_file = '<space>rsf',
        send_line = '<space>rsl',
        send_paragraph = '<space>rsp',
        send_until_cursor = '<space>rsu',
        send_mark = '<space>rsm',
        send_code_block = '<space>rsb',
        send_code_block_and_move = '<space>rsn',
        mark_motion = '<space>rmc',
        mark_visual = '<space>rmc',
        remove_mark = '<space>rmd',
        cr = '<space>rs<cr>',
        interrupt = '<space>rs<space>',
        exit = '<space>rsq',
        clear = '<space>rcl',
    },
    -- If the highlight is on, you can change how it looks
    -- For the available options, check nvim_set_hl
    highlight = {},
    ignore_blank_lines = true, -- ignore blank lines when sending visual select lines
}

-- iron also has a list of commands, see :h iron-commands for all available commands
vim.keymap.set('n', '<space>rf', '<cmd>IronFocus<cr>')
vim.keymap.set('n', '<space>rh', '<cmd>IronHide<cr>')
