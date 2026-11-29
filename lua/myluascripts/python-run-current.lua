-- lua/myluascripts/python-run-current.lua
local M = {}

-- internal state for the floating terminal
local state = {
    buf = nil,
    win = nil,
}

-- helper to check validity of buffer and window
local function is_valid(buf, win)
    return buf
        and vim.api.nvim_buf_is_valid(buf)
        and win
        and vim.api.nvim_win_is_valid(win)
end

-- helper to create/open floating terminal
local function open_terminal()
    if is_valid(state.buf, state.win) then
        vim.api.nvim_set_current_win(state.win)
        vim.api.nvim_buf_set_lines(state.buf, 0, -1, false, {})
        return
    end

    state.buf = vim.api.nvim_create_buf(false, true)

    state.win = vim.api.nvim_open_win(state.buf, true, {
        relative = "editor",
        width = math.floor(vim.o.columns * 0.7),
        height = math.floor(vim.o.lines * 0.3),
        row = math.floor(vim.o.lines * 0.6),
        col = math.floor(vim.o.columns * 0.15),
        style = "minimal",
        border = "rounded",
    })

    vim.bo[state.buf].bufhidden = "wipe"
end

-- run the current Python file in the floating terminal
function M.run_current()
    if vim.bo.filetype ~= "python" then
        vim.notify("Not a Python buffer", vim.log.levels.WARN)
        return
    end

    vim.cmd("write")

    local file = vim.fn.expand("%:p")
    -- nvim is opened at the project root, so make it importable (e.g. `from src...`)
    local root = vim.fn.getcwd()
    open_terminal()

    vim.fn.termopen({ "python", file }, {
        cwd = root,
        env = { PYTHONPATH = root .. ":" .. (vim.env.PYTHONPATH or "") },
        on_stdout = function()
            if is_valid(state.buf, state.win) then
                vim.api.nvim_win_set_cursor(
                    state.win,
                    { vim.api.nvim_buf_line_count(state.buf), 0 }
                )
            end
        end,
    })
end

-- explicitly close the floating terminal
function M.close_terminal()
    if state.win and vim.api.nvim_win_is_valid(state.win) then
        vim.api.nvim_win_close(state.win, true)
        state.win = nil
        state.buf = nil
    end
end

return M
