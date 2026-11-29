-- TODO: decide between this and harpoon system
-- bookmarks.lua
-- Lightweight bookmark system with visual signs and jump navigation

-- Namespace for bookmarks
local ns = vim.api.nvim_create_namespace("line_bookmarks")

-- Define a sign in the sign column
vim.fn.sign_define("BookmarkSign", {text = "🔖", texthl = "Todo", numhl = ""})

-- Table to store bookmarks per buffer
local bookmarks = {}

local function get_buf_bookmarks(bufnr)
    bufnr = bufnr or vim.api.nvim_get_current_buf()
    bookmarks[bufnr] = bookmarks[bufnr] or {}
    return bookmarks[bufnr]
end

-- Toggle a bookmark on the current line
function _G.toggle_bookmark()
    local bufnr = vim.api.nvim_get_current_buf()
    local line = vim.api.nvim_win_get_cursor(0)[1]

    local buf_marks = get_buf_bookmarks(bufnr)
    if buf_marks[line] then
        -- Remove bookmark
        vim.fn.sign_unplace("bookmarks", {buffer = bufnr, id = line})
        buf_marks[line] = nil
    else
        -- Add bookmark
        vim.fn.sign_place(line, "bookmarks", "BookmarkSign", bufnr, {lnum = line, priority = 10})
        buf_marks[line] = true
    end
end

-- Jump to next bookmark in the current buffer
function _G.next_bookmark()
    local bufnr = vim.api.nvim_get_current_buf()
    local line = vim.api.nvim_win_get_cursor(0)[1]
    local buf_marks = get_buf_bookmarks(bufnr)

    local next_line = nil
    for l in pairs(buf_marks) do
        if l > line and (not next_line or l < next_line) then
            next_line = l
        end
    end
    if next_line then
        vim.api.nvim_win_set_cursor(0, {next_line, 0})
    end
end

-- Jump to previous bookmark in the current buffer
function _G.prev_bookmark()
    local bufnr = vim.api.nvim_get_current_buf()
    local line = vim.api.nvim_win_get_cursor(0)[1]
    local buf_marks = get_buf_bookmarks(bufnr)

    local prev_line = nil
    for l in pairs(buf_marks) do
        if l < line and (not prev_line or l > prev_line) then
            prev_line = l
        end
    end
    if prev_line then
        vim.api.nvim_win_set_cursor(0, {prev_line, 0})
    end
end

-- Key mappings
vim.keymap.set(
    "n",
    "<leader>m",
    "<cmd>lua toggle_bookmark()<CR>",
    {noremap = true, silent = true},
    { desc = "Toggle bookmark" }
)
vim.keymap.set(
    "n",
    "<C-j>",
    "<cmd>lua next_bookmark()<CR>",
    {noremap = true, silent = true},
    { desc = "Go to next line bookmark" }
)
vim.keymap.set(
    "n",
    "<C-k>",
    "<cmd>lua prev_bookmark()<CR>",
    {noremap = true, silent = true},
    { desc = "Go to previous line bookmark" }
)

-- Optional: toggle bookmark in insert mode as well
vim.keymap.set(
    "i",
    "<C-m>",
    "<Esc><cmd>lua toggle_bookmark()<CR>a",
    {noremap = true, silent = true},
    { desc = "Toggle bookmark" }
)

return {
    toggle = toggle_bookmark,
    next = next_bookmark,
    prev = prev_bookmark,
}
