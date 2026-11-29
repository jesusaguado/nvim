local builtin = require('telescope.builtin')
vim.keymap.set(
    'n',
    '<leader>ff',
    builtin.find_files,
    { desc = 'Telescope find files' }
)
vim.keymap.set(
    'n',
    '<leader>fg',
    builtin.git_status,
    { desc = 'Telescope git modified files (vs HEAD)' }
)

vim.keymap.set(
    'n',
    '<leader>fs',
    function()
        local query = vim.fn.input("Grep > ")
        if query == nil or query == "" then
            vim.cmd('redraw')  -- clears "Grep >"
            vim.notify("Grep cancelled (empty query)", vim.log.levels.INFO)
            return
        end
        require('telescope.builtin').grep_string({
            search = query,
        })
    end,
    { desc = 'Telescope grep string' }
)



vim.keymap.set(
    'n',
    '<leader>fa',
    function()
        builtin.find_files({ no_ignore = true, hidden = true })
    end,
    { desc = 'Telescope find ALL files (inc. hidden + ignored)' }
)

vim.keymap.set('n', '<leader>fc', function()
    builtin.colorscheme({ enable_preview = true })
end, { desc = 'Telescope colorscheme (live preview)' })

--[[
These were provided in the official telescope repo

https://github.com/nvim-telescope/telescope.nvim


vim.keymap.set('n', '<leader>fg', builtin.live_grep, { desc = 'Telescope live grep' })
vim.keymap.set('n', '<leader>fb', builtin.buffers, { desc = 'Telescope buffers' })
vim.keymap.set('n', '<leader>fh', builtin.help_tags, { desc = 'Telescope help tags' })
]]
