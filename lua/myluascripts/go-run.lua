local terminal_buf = nil
local terminal_win = nil

local function open_float(cmd)
    if terminal_win and vim.api.nvim_win_is_valid(terminal_win) then
        vim.api.nvim_win_close(terminal_win, true)
    end
    local width  = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines   * 0.7)
    local buf = vim.api.nvim_create_buf(false, true)
    local win = vim.api.nvim_open_win(buf, true, {
        relative = "editor",
        width    = width,
        height   = height,
        row      = math.floor((vim.o.lines   - height) / 2),
        col      = math.floor((vim.o.columns - width)  / 2),
        style    = "minimal",
        border   = "rounded",
    })
    terminal_buf = buf
    terminal_win = win
    vim.fn.termopen(cmd)
    vim.cmd("startinsert")
end

vim.keymap.set("n", "<leader>gr", function()
    open_float("go run " .. vim.fn.expand("%:p"))
end, { desc = "Go: run current file" })

vim.keymap.set("n", "<leader>gb", function()
    open_float("go build ./...")
end, { desc = "Go: build" })

vim.keymap.set("n", "<leader>gt", function()
    open_float("go test ./...")
end, { desc = "Go: test all" })

vim.keymap.set("n", "<leader>gtf", function()
    open_float("go test " .. vim.fn.expand("%:p:h"))
end, { desc = "Go: test current package" })

vim.keymap.set("n", "<leader>gc", function()
    if terminal_win and vim.api.nvim_win_is_valid(terminal_win) then
        vim.api.nvim_win_close(terminal_win, true)
    end
end, { desc = "Go: close terminal" })

vim.keymap.set("n", "<leader>gsc", function()
    open_float("staticcheck -checks=all ./...")
end, { desc = "Go: staticcheck all families (SA+S+ST+QF)" })
