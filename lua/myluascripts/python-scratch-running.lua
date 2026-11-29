-- lua/myluascripts/python-scratch-running.lua
local M = {}
local scratch_file = vim.fn.stdpath("cache").."/scratch.py"

function M.open_scratch()
    vim.cmd("edit "..scratch_file)
end

function M.run_scratch()
    vim.cmd("write") -- save buffer
    local cmd = "python " .. scratch_file

    -- open a floating terminal and run the command
    vim.api.nvim_open_win(vim.api.nvim_create_buf(false, true), true, {
        relative = "editor",
        width = math.floor(vim.o.columns * 0.7),
        height = math.floor(vim.o.lines * 0.3),
        row = math.floor(vim.o.lines * 0.6),
        col = math.floor(vim.o.columns * 0.15),
        style = "minimal",
        border = "rounded"
    })

    vim.fn.termopen(cmd)
end

return M
