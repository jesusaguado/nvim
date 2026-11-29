local state = { buf = -1, win = -1 }

local function open_lazygit()
    local width = math.floor(vim.o.columns * 0.95)
    local height = math.floor(vim.o.lines * 0.9)
    local col = math.floor((vim.o.columns - width) / 2)
    local row = math.floor((vim.o.lines - height) / 2)

    local buf = vim.api.nvim_create_buf(false, true)
    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width = width,
        height = height,
        col = col,
        row = row,
        style = "minimal",
        border = "rounded",
    })

    state.buf = buf
    state.win = win

    vim.fn.termopen("lazygit", {
        cwd = vim.fn.getcwd(),
        on_exit = function()
            vim.schedule(function()
                if vim.api.nvim_win_is_valid(state.win) then
                    vim.api.nvim_win_close(state.win, true)
                end
                if vim.api.nvim_buf_is_valid(state.buf) then
                    vim.api.nvim_buf_delete(state.buf, { force = true })
                end
                state.buf = -1
                state.win = -1
            end)
        end,
    })

    vim.cmd("startinsert")
end

local function toggle()
    if vim.api.nvim_win_is_valid(state.win) then
        vim.api.nvim_win_close(state.win, true)
        if vim.api.nvim_buf_is_valid(state.buf) then
            vim.api.nvim_buf_delete(state.buf, { force = true })
        end
        state.buf = -1
        state.win = -1
    else
        open_lazygit()
    end
end

vim.keymap.set("n", "<leader>gg", toggle, { desc = "Toggle lazygit" })
