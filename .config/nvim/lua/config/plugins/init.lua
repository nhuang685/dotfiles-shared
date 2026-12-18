-- Keep the existing setup order for these plugins.
local load_order = {
    'ui',
    'repl',
    'tools',
    'telescope',
    'lsp',
    'formatting',
    'completion',
    'treesitter',
}

for _, module in ipairs(load_order) do
    require('config.plugins.' .. module)
end

local plugins_dir = vim.fs.dirname(debug.getinfo(1, 'S').source:sub(2))
for name, kind in vim.fs.dir(plugins_dir) do
    if kind == 'file' and name ~= 'init.lua' then
        local module = name:match '^(.+)%.lua$'
        if module and not vim.tbl_contains(load_order, module) then require('config.plugins.' .. module) end
    end
end
