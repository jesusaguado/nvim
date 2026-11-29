-- Vimwiki tag helpers.
--
-- Tag format: a single line anywhere in the file (conventionally near the top)
--     <!-- tags: PENDING PRIVATE -->
-- Tags are whitespace-separated, case-sensitive (uppercase by convention),
-- and hidden from rendered markdown because they live in an HTML comment.
--
-- Commands:
--     :VimwikiTagAdd    <TAG>   add TAG to current buffer (creates the line if missing)
--     :VimwikiTagRemove <TAG>   remove TAG from current buffer
--     :VimwikiTagToggle <TAG>   add TAG if absent, remove it if present
--     :VimwikiTagList            echo tags of current buffer
--     :VimwikiTagFind   <TAG>   populate quickfix with wiki files carrying TAG

local M = {}

local TAG_LINE_PATTERN = "^<!%-%- tags:(.-)%-%->%s*$"
local TAG_LINE_PREFIX  = "<!-- tags: "
local TAG_LINE_SUFFIX  = " -->"

local function wiki_path()
    local list = vim.g.vimwiki_list or {}
    local first = list[1] or {}
    local p = first.path or "~/.personalsync/wiki"
    return vim.fn.expand(p)
end

-- Returns (lnum, tags_table) for the first tag line in `bufnr`, or (nil, {}).
local function find_tag_line(bufnr)
    bufnr = bufnr or 0
    local lines = vim.api.nvim_buf_get_lines(bufnr, 0, -1, false)
    for i, line in ipairs(lines) do
        local body = line:match(TAG_LINE_PATTERN)
        if body then
            local tags = {}
            for t in body:gmatch("%S+") do
                table.insert(tags, t)
            end
            return i - 1, tags
        end
    end
    return nil, {}
end

local function render_tag_line(tags)
    return TAG_LINE_PREFIX .. table.concat(tags, " ") .. TAG_LINE_SUFFIX
end

local function set_tags(bufnr, tags)
    bufnr = bufnr or 0
    local lnum = find_tag_line(bufnr)
    local new_line = render_tag_line(tags)
    if lnum then
        vim.api.nvim_buf_set_lines(bufnr, lnum, lnum + 1, false, { new_line })
    else
        -- Insert at the very top, no separator — the caller asked for
        -- the tag line to sit flush with whatever follows.
        vim.api.nvim_buf_set_lines(bufnr, 0, 0, false, { new_line })
    end
end

-- True if `tag` is in `tags`.
local function contains(tags, tag)
    for _, t in ipairs(tags) do
        if t == tag then return true end
    end
    return false
end

function M.add(tag)
    if not tag or tag == "" then
        vim.notify("VimwikiTagAdd: missing tag", vim.log.levels.ERROR)
        return
    end
    local _, tags = find_tag_line(0)
    if contains(tags, tag) then
        vim.notify("tag already present: " .. tag, vim.log.levels.INFO)
        return
    end
    table.insert(tags, tag)
    set_tags(0, tags)
    vim.notify("added tag: " .. tag, vim.log.levels.INFO)
end

function M.remove(tag)
    if not tag or tag == "" then
        vim.notify("VimwikiTagRemove: missing tag", vim.log.levels.ERROR)
        return
    end
    local lnum, tags = find_tag_line(0)
    if not lnum then
        vim.notify("no tag line in this buffer", vim.log.levels.WARN)
        return
    end
    local kept = {}
    local found = false
    for _, t in ipairs(tags) do
        if t == tag then
            found = true
        else
            table.insert(kept, t)
        end
    end
    if not found then
        vim.notify("tag not present: " .. tag, vim.log.levels.WARN)
        return
    end
    if #kept == 0 then
        vim.api.nvim_buf_set_lines(0, lnum, lnum + 1, false, {})
    else
        vim.api.nvim_buf_set_lines(0, lnum, lnum + 1, false, { render_tag_line(kept) })
    end
    vim.notify("removed tag: " .. tag, vim.log.levels.INFO)
end

function M.toggle(tag)
    if not tag or tag == "" then
        vim.notify("VimwikiTagToggle: missing tag", vim.log.levels.ERROR)
        return
    end
    local _, tags = find_tag_line(0)
    if contains(tags, tag) then
        M.remove(tag)
    else
        M.add(tag)
    end
end

function M.list()
    local _, tags = find_tag_line(0)
    if #tags == 0 then
        vim.notify("no tags", vim.log.levels.INFO)
    else
        vim.notify("tags: " .. table.concat(tags, " "), vim.log.levels.INFO)
    end
end

-- Populate the quickfix list with files in the wiki that carry `tag`.
function M.find(tag)
    if not tag or tag == "" then
        vim.notify("VimwikiTagFind: missing tag", vim.log.levels.ERROR)
        return
    end
    local dir = wiki_path()
    -- \b works with ripgrep; we rely on grepprg being rg if set, else fall back.
    local pattern = string.format([[^<!-- tags:.*\b%s\b.*-->]], tag)
    local cmd
    if vim.fn.executable("rg") == 1 then
        cmd = string.format("rg --vimgrep --no-heading -g '*.md' %q %q",
            pattern, dir)
    else
        cmd = string.format("grep -rEn --include='*.md' %q %q", pattern, dir)
    end
    local out = vim.fn.systemlist(cmd)
    if vim.v.shell_error ~= 0 and #out == 0 then
        vim.notify("no files with tag: " .. tag, vim.log.levels.INFO)
        return
    end
    vim.fn.setqflist({}, " ", { title = "vimwiki tag: " .. tag, lines = out })
    vim.cmd("copen")
end

vim.api.nvim_create_user_command("VimwikiTagAdd",
    function(o) M.add(o.args) end, { nargs = 1 })
vim.api.nvim_create_user_command("VimwikiTagRemove",
    function(o) M.remove(o.args) end, { nargs = 1 })
vim.api.nvim_create_user_command("VimwikiTagToggle",
    function(o) M.toggle(o.args) end, { nargs = 1 })
vim.api.nvim_create_user_command("VimwikiTagList",
    function() M.list() end, {})
vim.api.nvim_create_user_command("VimwikiTagFind",
    function(o) M.find(o.args) end, { nargs = 1 })

return M
