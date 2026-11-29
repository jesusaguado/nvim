local ls = require("luasnip")
local s  = ls.snippet
local t  = ls.text_node
local i  = ls.insert_node

local M = {}

M.snippets = {
    s({ trig = "fn", name = "fn", dscr = "function definition" }, {
        t("func "), i(1, "name"), t("("), i(2), t(") "), i(3), t({ " {", "\t" }),
        i(4), t({ "", "}" }),
    }),

    s({ trig = "iferr", name = "iferr", dscr = "if err != nil" }, {
        t({ "if err != nil {", "\t" }), i(1, "return err"), t({ "", "}" }),
    }),

    s({ trig = "main", name = "main", dscr = "main function" }, {
        t({ "func main() {", "\t" }), i(1), t({ "", "}" }),
    }),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
