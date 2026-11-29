local M = {}

local non_formatters = { pyright = true, lua_ls = true, vtsls = true, eslint = true }

-- Filetypes formatted by the project's prettier instead of an LSP (TICK-011)
local prettier_fts = {
    typescript = true,
    typescriptreact = true,
    javascript = true,
    javascriptreact = true,
    css = true,
    scss = true,
    json = true,
    jsonc = true,
}

-- Only the repo's own prettier (devDependency) — never a global fallback
local function find_prettier(bufnr)
    local name = vim.api.nvim_buf_get_name(bufnr)
    if name == "" then
        return nil
    end
    for dir in vim.fs.parents(name) do
        local bin = dir .. "/node_modules/.bin/prettier"
        if vim.fn.executable(bin) == 1 then
            return bin
        end
    end
end

-- Character offsets (prettier counts chars, not bytes) of lines [l1, l2], 1-based inclusive
local function char_range(lines, l1, l2)
    local start = 0
    for i = 1, l1 - 1 do
        start = start + vim.fn.strchars(lines[i]) + 1
    end
    local stop = start
    for i = l1, l2 do
        stop = stop + vim.fn.strchars(lines[i]) + 1
    end
    return start, stop - 1
end

-- Apply only the changed hunks so marks, folds and the cursor survive
local function apply_diff(bufnr, old, new)
    local diff = (vim.text and vim.text.diff or vim.diff)(
        table.concat(old, "\n") .. "\n",
        table.concat(new, "\n") .. "\n",
        { result_type = "indices", algorithm = "histogram" }
    )
    for i = #diff, 1, -1 do
        local sa, ca, sb, cb = unpack(diff[i])
        local repl = vim.list_slice(new, sb, sb + cb - 1)
        if ca == 0 then
            vim.api.nvim_buf_set_lines(bufnr, sa, sa, true, repl)
        else
            vim.api.nvim_buf_set_lines(bufnr, sa - 1, sa - 1 + ca, true, repl)
        end
    end
end

-- opts.range = { l1, l2 } (1-based lines) formats only the enclosing nodes
function M.prettier(bufnr, opts)
    bufnr = bufnr or vim.api.nvim_get_current_buf()
    opts = opts or {}
    local bin = find_prettier(bufnr)
    if not bin then
        vim.notify("prettier: no node_modules/.bin/prettier in this project — not formatting",
            vim.log.levels.WARN)
        return false
    end

    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, true)
    local cmd = { bin, "--stdin-filepath", vim.api.nvim_buf_get_name(bufnr) }
    if opts.range then
        local s, e = char_range(lines, opts.range[1], opts.range[2])
        vim.list_extend(cmd, { "--range-start", tostring(s), "--range-end", tostring(e) })
    end

    local res = vim.system(cmd, {
        stdin = table.concat(lines, "\n") .. "\n",
        cwd = vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)),
        text = true,
    }):wait(5000)
    if res.code ~= 0 then
        vim.notify("prettier failed:\n" .. (res.stderr or ""), vim.log.levels.ERROR)
        return false
    end

    local new = vim.split((res.stdout:gsub("\n$", "")), "\n", { plain = true })
    apply_diff(bufnr, lines, new)
    return true
end

local function visual_range()
    local mode = vim.fn.mode()
    if mode == "v" or mode == "V" or mode == "\22" then
        local a, b = vim.fn.line("v"), vim.fn.line(".")
        vim.api.nvim_feedkeys(vim.keycode("<Esc>"), "nx", false)
        return { math.min(a, b), math.max(a, b) }
    end
end

function M.format(opts)
    if prettier_fts[vim.bo.filetype] then
        M.prettier(0, { range = visual_range() })
        return
    end
    vim.lsp.buf.format(vim.tbl_extend("force", {
        filter = function(client)
            return not non_formatters[client.name]
        end,
    }, opts or {}))
end

vim.g.format_on_save = true
-- Prettier on save is opt-in per project: set `vim.g.prettier_on_save = true` in the
-- project's `.nvim.lua` (exrc), or toggle with <leader>fp
if vim.g.prettier_on_save == nil then
    vim.g.prettier_on_save = false
end

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = { "*.py", "*.go", "*.md" },
    callback = function()
        if vim.g.format_on_save then
            M.format({ async = false })
        end
    end,
    desc = "Format on save (LSP)",
})

vim.api.nvim_create_autocmd("BufWritePre", {
    pattern = { "*.ts", "*.tsx", "*.js", "*.jsx", "*.mjs", "*.cjs", "*.css", "*.scss", "*.json" },
    callback = function(ev)
        if vim.g.format_on_save and vim.g.prettier_on_save then
            M.prettier(ev.buf)
        end
    end,
    desc = "Format on save (prettier, opt-in)",
})

return M
