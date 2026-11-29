-- VimWiki uses its own filetype even when syntax = 'markdown'
local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local line_begin = require("luasnip.extras.conditions.expand").line_begin

local M = {}

M.snippets = {
    -- cb: Fenced code block with language
    s({ trig = "fence", name = "code block", dscr = "Fenced code block with language" },
        {
            t("```"),
            i(1, "python"),
            t({ "", "" }),
            i(0),
            t({ "", "```" }),
        },
        { condition = line_begin }
    ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
