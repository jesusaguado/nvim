vim.opt.clipboard = "unnamedplus"
--[[
Sync clipboard between OS and Neovim. Schedule the setting after `UiEnter` because it can
increase startup-time. Remove this option if you want your OS clipboard to remain independent.
See `:help 'clipboard'`
vim.api.nvim_create_autocmd('UIEnter', {
    callback = function()
        vim.o.clipboard = 'unnamedplus'
    end,
})
]]

-- Yank current file path / name to the unnamed and system registers.
-- Works in oil buffers too (yanks the directory being browsed).
local function yank_path(modifier, label)
    local path = vim.api.nvim_buf_get_name(0)
    if vim.bo.filetype == "oil" then
        local ok, oil = pcall(require, "oil")
        path = ok and oil.get_current_dir() or path
        path = path:gsub("/$", "") -- so :t returns the dir name, not ""
    end
    if path == "" then
        vim.notify("Buffer has no file name", vim.log.levels.WARN)
        return
    end
    local value = vim.fn.fnamemodify(path, modifier)
    vim.fn.setreg('"', value)
    vim.fn.setreg("+", value)
    vim.notify("Yanked " .. label .. ": " .. value)
end

vim.keymap.set("n", "<leader>yp", function() yank_path(":.", "relative path") end, { desc = "Yank relative file path" })
vim.keymap.set("n", "<leader>yP", function() yank_path(":p", "absolute path") end, { desc = "Yank absolute file path" })
vim.keymap.set("n", "<leader>yn", function() yank_path(":t", "file name") end, { desc = "Yank file name" })
