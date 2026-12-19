-- Highlight every occurrence of the symbol under the cursor (normal mode, current buffer).
-- Works with any attached LSP server supporting textDocument/documentHighlight.
--
-- Uses its own timer rather than CursorHold: that event depends on 'updatetime', which also
-- controls how soon the nohlsearch package (see highlight.lua) hides search results.
--
-- Colours: LspReferenceText, LspReferenceRead and LspReferenceWrite highlight groups.

local DELAY_MS = 150
local METHOD = "textDocument/documentHighlight"

-- namespace Neovim draws LSP references in
local ns = vim.api.nvim_create_namespace("nvim.lsp.references")
local timer = assert(vim.uv.new_timer())
local cancel_request = function() end
local generation = 0 -- bumped on every reset, so late responses can be ignored

local function reset(buf)
    generation = generation + 1
    timer:stop()
    cancel_request()
    cancel_request = function() end
    vim.lsp.util.buf_clear_references(buf)
end

local function cursor_on_highlight(buf)
    local cursor = vim.api.nvim_win_get_cursor(0)
    local pos = { cursor[1] - 1, cursor[2] }
    local marks = vim.api.nvim_buf_get_extmarks(buf, ns, pos, pos, { overlap = true, details = true })
    for _, mark in ipairs(marks) do
        local end_row, end_col = mark[4].end_row, mark[4].end_col
        -- the end is exclusive, but overlap also matches marks ending right at the cursor
        if end_row and (end_row > pos[1] or (end_row == pos[1] and end_col > pos[2])) then
            return true
        end
    end
    return false
end

local function request(buf)
    local current = generation
    local win = vim.api.nvim_get_current_win()
    local _, cancel = vim.lsp.buf_request(buf, METHOD, function(client)
        return vim.lsp.util.make_position_params(win, client.offset_encoding)
    end, function(err, result, ctx)
        local client = vim.lsp.get_client_by_id(ctx.client_id)
        if err or not result or not client or current ~= generation then
            return
        end
        vim.lsp.util.buf_highlight_references(buf, result, client.offset_encoding)
    end, function() end) -- stay silent if no server supports the method
    cancel_request = cancel
end

local function schedule(buf)
    reset(buf)
    if vim.api.nvim_get_mode().mode ~= "n" or #vim.lsp.get_clients({ bufnr = buf, method = METHOD }) == 0 then
        return
    end
    local current = generation
    timer:start(DELAY_MS, 0, vim.schedule_wrap(function()
        if current == generation and vim.api.nvim_get_mode().mode == "n" then
            request(buf)
        end
    end))
end

local group = vim.api.nvim_create_augroup("my-lsp-references", { clear = true })

vim.api.nvim_create_autocmd("CursorMoved", {
    group = group,
    desc = "Highlight references of the symbol under the cursor",
    callback = function(args)
        -- moving within the same symbol, or between its occurrences: nothing to update
        if not cursor_on_highlight(args.buf) then
            schedule(args.buf)
        end
    end,
})

vim.api.nvim_create_autocmd({ "TextChanged", "InsertLeave" }, {
    group = group,
    desc = "Refresh reference highlights after an edit",
    callback = function(args)
        schedule(args.buf)
    end,
})

vim.api.nvim_create_autocmd({ "InsertEnter", "BufLeave" }, {
    group = group,
    desc = "Clear reference highlights",
    callback = function(args)
        reset(args.buf)
    end,
})
