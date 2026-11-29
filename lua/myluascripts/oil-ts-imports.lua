-- vtsls only advertises `didRename` (not `willRename`), so Oil's autosave never sees its
-- import edits: vtsls pushes them afterwards via `workspace/applyEdit`, and Neovim applies
-- them to (possibly hidden) buffers without writing. This saves those buffers, but only for
-- edits that arrive shortly after an Oil move of JS/TS files.
local M = {}

local WINDOW_MS = 5000
local rename_deadline = 0

local function is_js_ts(path)
    return path:match("%.[cm]?[jt]sx?$") ~= nil
end

vim.api.nvim_create_autocmd("User", {
    pattern = "OilActionsPost",
    callback = function(args)
        for _, action in ipairs(args.data.actions) do
            if action.type == "move" then
                local src = action.src_url:gsub("^oil://", "")
                -- folders count too: moving a directory rewrites imports into it
                if is_js_ts(src) or action.entry_type == "directory" then
                    rename_deadline = vim.uv.now() + WINDOW_MS
                    return
                end
            end
        end
    end,
})

local function edit_uris(edit)
    local uris = {}
    for uri in pairs(edit.changes or {}) do
        uris[uri] = true
    end
    for _, change in ipairs(edit.documentChanges or {}) do
        if change.textDocument then
            uris[change.textDocument.uri] = true
        end
    end
    return uris
end

--- `workspace/applyEdit` handler for vtsls: default behaviour, plus autosave after Oil moves.
function M.apply_edit(err, params, ctx)
    if vim.uv.now() > rename_deadline then
        return vim.lsp.handlers["workspace/applyEdit"](err, params, ctx)
    end

    -- only save buffers that had no unsaved changes before the edit (like oil's "unmodified")
    local clean = {}
    for uri in pairs(edit_uris(params.edit)) do
        local buf = vim.uri_to_bufnr(uri)
        if not vim.api.nvim_buf_is_loaded(buf) or not vim.bo[buf].modified then
            clean[#clean + 1] = buf
        end
    end

    local result = vim.lsp.handlers["workspace/applyEdit"](err, params, ctx)
    if result.applied then
        for _, buf in ipairs(clean) do
            vim.api.nvim_buf_call(buf, function()
                vim.cmd("silent noautocmd update")
            end)
        end
        vim.notify(("Imports updated in %d file(s) after move."):format(#clean), vim.log.levels.INFO)
    end
    return result
end

return M
