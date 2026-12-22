-- PyCharm-style numbered bookmarks (file:line), persisted per git root.
-- The sign column shows "N󰃀" on the bookmarked line, coloured via
-- MarkSignHL (re-applied on colorscheme change).
--
--   <M-1>..<M-9> / <leader>1..9   jump to bookmark N (any file)
--   <leader>m1..9                 set bookmark N here (moves it if it exists
--                                 elsewhere; removes it if it's on this line)
--   <C-e>                         picker with the project's bookmarks
--   <leader>mx / <leader>ma       delete / annotate bookmark under cursor
--   (other markit defaults live under <leader>m…, see which-key)

-- 10 groups so that group index == digit (markit numbers groups from 0).
local bookmarks = {}
for i = 0, 9 do
    -- digit + nf-md-bookmark: the icon separates the digit from the line number
    table.insert(bookmarks, { sign = i .. "󰃀", virt_text = "", annotate = false })
end

-- Theme-aware colour for the bookmark sign (DiagnosticWarn, orange/yellow in
-- most schemes). The row's line number is left untouched.
local function set_bookmark_highlights()
    local function fg(name) return vim.api.nvim_get_hl(0, { name = name, link = false }).fg end
    vim.api.nvim_set_hl(0, "MarkSignHL", { fg = fg("DiagnosticWarn"), bold = true })
end

-- PyCharm semantics: one line per digit.
local function assign_bookmark(n)
    local bm = require("markit").bookmark_state
    local bufnr = vim.api.nvim_get_current_buf()
    local line = vim.api.nvim_win_get_cursor(0)[1]

    local group = bm.groups[n]
    if group and group.marks[bufnr] then
        for _, mark in pairs(group.marks[bufnr]) do
            if mark.line == line then
                bm:toggle_mark(n) -- already here: remove it
                bm:save()
                return
            end
        end
    end

    if group then
        bm:delete_all(n)
    else
        bm:init(n)
    end
    bm:place_mark(n)
    bm:save() -- markit otherwise only writes on VimLeavePre
end

-- markit's own next_bookmarkN reads the JSON files of *all* projects from
-- disk; jump using the in-memory state (current project) and the extmark,
-- which follows the line as the buffer is edited.
local function jump_bookmark(n)
    local group = require("markit").bookmark_state.groups[n]
    if group then
        for bufnr, marks in pairs(group.marks) do
            if vim.api.nvim_buf_is_valid(bufnr) then
                for _, mark in pairs(marks) do
                    local pos = mark.extmark_id
                        and vim.api.nvim_buf_get_extmark_by_id(bufnr, group.ns, mark.extmark_id, {})
                    local row = (pos and pos[1]) and pos[1] + 1 or mark.line
                    local col = (pos and pos[2]) or mark.col or 0
                    vim.cmd.buffer(bufnr)
                    pcall(vim.api.nvim_win_set_cursor, 0, { row, col })
                    return
                end
            end
        end
    end
    vim.notify("Bookmark " .. n .. " not set", vim.log.levels.INFO)
end

return {
    {
        "2kabhishek/pickme.nvim",
        dependencies = { "nvim-telescope/telescope.nvim" },
        opts = {
            picker_provider = "telescope",
            add_default_keybindings = false,
        },
    },
    {
        "2kabhishek/markit.nvim",
        event = "VeryLazy",
        dependencies = { "2kabhishek/pickme.nvim", "nvim-lua/plenary.nvim" },
        opts = {
            builtin_marks = {},
            sign_priority = { lower = 10, upper = 15, builtin = 8, bookmark = 20 },
            bookmarks = bookmarks,
        },
        config = function(_, opts)
            require("markit").setup(opts)

            set_bookmark_highlights()
            vim.api.nvim_create_autocmd("ColorScheme", {
                group = vim.api.nvim_create_augroup("BookmarkHighlights", { clear = true }),
                callback = set_bookmark_highlights,
            })

            for n = 1, 9 do
                vim.keymap.set("n", "<M-" .. n .. ">", function() jump_bookmark(n) end,
                    { desc = "Go to bookmark " .. n })
                vim.keymap.set("n", "<leader>" .. n, function() jump_bookmark(n) end,
                    { desc = "Go to bookmark " .. n })
                -- overrides markit's default <leader>mN (plain toggle)
                vim.keymap.set("n", "<leader>m" .. n, function() assign_bookmark(n) end,
                    { desc = "Set/move/remove bookmark " .. n })
            end

            vim.keymap.set("n", "<C-e>", function()
                require("markit").bookmarks_list_project()
            end, { desc = "Bookmarks (project)" })
        end,
    },
}
