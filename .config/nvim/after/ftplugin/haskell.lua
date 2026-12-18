local ht = require 'haskell-tools'
local bufnr = vim.api.nvim_get_current_buf()

local function map(keys, action, description, mode, expr)
    mode = mode or 'n'
    vim.keymap.set(mode, keys, action, { buffer = bufnr, silent = true, desc = 'Haskell: ' .. description, expr = expr })
    local undo = ("execute 'silent! %sunmap <buffer> %s'"):format(mode, keys)
    vim.b.undo_ftplugin = vim.b.undo_ftplugin and (vim.b.undo_ftplugin .. ' | ' .. undo) or undo
end

map('K', '<cmd>Haskell hover<cr>', 'Hover actions')
map('grd', '<cmd>Haskell definition<cr>', 'Go to definition with Hoogle fallback')
map('<leader>sH', ht.hoogle.hoogle_signature, 'Search Hoogle for the signature under the cursor')
map('<leader>ra', ht.lsp.buf_eval_all, 'Evaluate all HLS snippets')

local function package_search(search, fallback)
    return function()
        local package = vim.fs.root(bufnr, function(name) return name == 'package.yaml' or vim.endswith(name, '.cabal') end)
        if package and vim.fn.filewritable(vim.api.nvim_buf_get_name(bufnr)) == 1 then
            search()
        else
            fallback()
        end
    end
end

local telescope = require 'telescope.builtin'
map('<leader>sf', package_search(ht.project.telescope_package_files, telescope.find_files), 'Find files in the package')
map('<leader>sg', package_search(ht.project.telescope_package_grep, telescope.live_grep), 'Live grep the package')
map('<leader>sp', ht.project.open_project_file, 'Open the project file')
map('<leader>sC', ht.project.open_package_cabal, 'Open the Cabal file')
map('<leader>sY', ht.project.open_package_yaml, 'Open package.yaml')

local function send_to_ghci(text)
    local paste = ht.repl.paste
    local saved_register = vim.fn.getreginfo 'z'
    vim.fn.setreg('z', text, 'v')
    local ok, err = pcall(paste, 'z')
    vim.fn.setreg('z', saved_register)
    if not ok then error(err) end
end

-- GHCi parses quoted arguments as Haskell strings.
local function ghci_quote(argument)
    local escaped = vim.fn.escape(argument, [[\"]]):gsub('%c', function(character)
        return ('\\%d\\&'):format(character:byte())
    end)
    return '"' .. escaped .. '"'
end

map('<leader>rv', function() ht.repl.toggle() end, 'Toggle the project GHCi REPL')
map('<leader>rR', function()
    ht.repl.quit()
    ht.repl.toggle()
end, 'Restart the project GHCi REPL')
map('<leader>rsq', function() ht.repl.quit() end, 'Quit the GHCi REPL')
map('<leader>rsf', function()
    local path = vim.api.nvim_buf_get_name(bufnr)
    if vim.fn.filereadable(path) ~= 1 then
        vim.notify('Haskell: The current file is missing or unreadable.', vim.log.levels.ERROR)
        return
    end

    local repl_command = ht.repl.mk_repl_cmd(path)
    if repl_command and repl_command[1] == 'ghci' then
        -- Standalone GHCi does not read hie.yaml or search beside an absolute target.
        send_to_ghci(':set ' .. ghci_quote('-i' .. vim.fs.dirname(path)))
    end
    send_to_ghci(':load ' .. ghci_quote(path))
end, 'Load the current file in GHCi')
map('<leader>rl', function() ht.repl.reload() end, 'Reload the current GHCi modules')
map('<leader>rt', function() ht.repl.cword_type() end, 'Query the type under the cursor in GHCi')
map('<leader>ri', function() ht.repl.cword_info() end, 'Query information about the name under the cursor in GHCi')
map('<leader>rp', function() ht.repl.paste(vim.v.register) end, 'Send a register to GHCi')
-- Use Neovim's motion regions so line ends and blockwise selections reach GHCi intact.
local motion_types = { char = 'v', line = 'V', block = vim.keycode '<C-v>' }
function _G.DotfilesHaskellSendToRepl(motion_type)
    local lines = vim.fn.getregion(vim.fn.getpos("'["), vim.fn.getpos("']"), { type = motion_types[motion_type] })
    send_to_ghci(lines)
end

local function repl_motion(keys)
    vim.go.operatorfunc = 'v:lua.DotfilesHaskellSendToRepl'
    return keys
end

map('<leader>rsc', function() return repl_motion 'g@' end, 'Send a motion to GHCi', 'n', true)
map('<leader>rsc', function() return repl_motion 'g@' end, 'Send the selection to GHCi', 'x', true)
map('<leader>rsl', function() return repl_motion 'g@_' end, 'Send the current line to GHCi', 'n', true)
