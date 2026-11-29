local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local rep = require("luasnip.extras").rep

local M = {}

M.snippets = {
    -- Note: A more full-featured "beg" snippet exists in environments.lua
    -- This is a minimal version for quick use
    s({ trig = "beg2", name = "begin-end (simple)" }, {
        t("\\begin{"), i(1, "env"), t("}"),
        t({"", "\t"}), i(0),
        t({"", "\\end{"}), rep(1), t("}")
    }),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
