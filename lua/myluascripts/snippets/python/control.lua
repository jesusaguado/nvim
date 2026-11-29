-- LuaSnip snippets for Python control flow
-- Migrated from UltiSnips: python/control.snippets
-- PY-004: 9 snippets

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local line_begin = require("luasnip.extras.conditions.expand").line_begin

local M = {}

M.snippets = {
  -- with: context manager
  s({ trig = "with", name = "with", dscr = "with context manager" },
    {
      t("with "), i(1, "expr"), t(" as "), i(2, "var"), t({ ":", "" }),
      t("\t"), i(3, "pass"),
    },
    { condition = line_begin }
  ),

  -- for: for loop
  s({ trig = "for", name = "for", dscr = "for loop" },
    {
      t("for "), i(1, "item"), t(" in "), i(2, "iterable"), t({ ":", "" }),
      t("\t"), i(3, "pass"),
    },
    { condition = line_begin }
  ),

  -- if: simple if
  s({ trig = "if", name = "if", dscr = "if statement" },
    {
      t("if "), i(1, "condition"), t({ ":", "" }),
      t("\t"), i(2, "pass"),
    },
    { condition = line_begin }
  ),

  -- ife: if/else
  s({ trig = "ife", name = "ife", dscr = "if/else statement" },
    {
      t("if "), i(1, "condition"), t({ ":", "" }),
      t("\t"), i(2, "pass"), t({ "", "" }),
      t({ "else:", "" }),
      t("\t"), i(3, "pass"),
    },
    { condition = line_begin }
  ),

  -- ifee: if/elif/else
  s({ trig = "ifee", name = "ifee", dscr = "if/elif/else statement" },
    {
      t("if "), i(1, "condition"), t({ ":", "" }),
      t("\t"), i(2, "pass"), t({ "", "" }),
      t("elif "), i(3, "condition"), t({ ":", "" }),
      t("\t"), i(4, "pass"), t({ "", "" }),
      t({ "else:", "" }),
      t("\t"), i(5, "pass"),
    },
    { condition = line_begin }
  ),

  -- try: try/except
  s({ trig = "try", name = "try", dscr = "try/except block" },
    {
      t({ "try:", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t("except "), i(2, "Exception"), t(" as "), i(3, "e"), t({ ":", "" }),
      t("\traise "), f(function(args) return args[1][1] end, { 3 }),
    },
    { condition = line_begin }
  ),

  -- trye: try/except/else
  s({ trig = "trye", name = "trye", dscr = "try/except/else block" },
    {
      t({ "try:", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t("except "), i(2, "Exception"), t(" as "), i(3, "e"), t({ ":", "" }),
      t("\traise "), f(function(args) return args[1][1] end, { 3 }), t({ "", "" }),
      t({ "else:", "" }),
      t("\t"), i(4, "pass"),
    },
    { condition = line_begin }
  ),

  -- tryf: try/except/finally
  s({ trig = "tryf", name = "tryf", dscr = "try/except/finally block" },
    {
      t({ "try:", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t("except "), i(2, "Exception"), t(" as "), i(3, "e"), t({ ":", "" }),
      t("\traise "), f(function(args) return args[1][1] end, { 3 }), t({ "", "" }),
      t({ "finally:", "" }),
      t("\t"), i(4, "pass"),
    },
    { condition = line_begin }
  ),

  -- tryef: try/except/else/finally
  s({ trig = "tryef", name = "tryef", dscr = "try/except/else/finally block" },
    {
      t({ "try:", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t("except "), i(2, "Exception"), t(" as "), i(3, "e"), t({ ":", "" }),
      t("\traise "), f(function(args) return args[1][1] end, { 3 }), t({ "", "" }),
      t({ "else:", "" }),
      t("\t"), i(4, "pass"), t({ "", "" }),
      t({ "finally:", "" }),
      t("\t"), i(5, "pass"),
    },
    { condition = line_begin }
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
