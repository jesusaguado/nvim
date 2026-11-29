-- LuaSnip snippets for Python functions and properties
-- Migrated from UltiSnips: python/functions.snippets
-- PY-003: 7 snippets

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local c = ls.choice_node
local f = ls.function_node
local line_begin = require("luasnip.extras.conditions.expand").line_begin

local M = {}

M.snippets = {
  -- deff: function or class method (simple)
  -- s({ trig = "deff", name = "deff", dscr = "function or class method" },
  --   {
  --     t("def "), i(1, "fname"), t("("),
  --     c(2, {
  --       t("self, "),
  --       t(""),
  --     }),
  --     i(3), t({ "):", "" }),
  --     t("\t"), i(0, "pass"),
  --   }
  -- ),
  -- def: function with docstrings
  s({ trig = "def", name = "def", dscr = "function with docstrings" },
    {
      t("def "), i(1, "function"), t("("),
      c(2, {
        t("self"),
        t("cls"),
        t(""),
      }),
      i(3), t({ "):", "" }),
      t('\t"""'), i(4, "TODO: Docstring."), t({ '"""', "" }),
      t("\t"), i(0, "pass"),
    },
    { condition = line_begin }
  ),

  -- defc: class method with docstrings
  s({ trig = "defc", name = "defc", dscr = "class method with docstrings" },
    {
      t({ "@classmethod", "" }),
      t("def "), i(1, "function"), t("(cls"),
      i(2), t({ "):", "" }),
      t('\t"""'), i(3, "TODO: Docstring."), t({ '"""', "" }),
      t("\t"), i(0, "pass"),
    },
    { condition = line_begin }
  ),

  -- defs: static method with docstrings
  s({ trig = "defs", name = "defs", dscr = "static method with docstrings" },
    {
      t({ "@staticmethod", "" }),
      t("def "), i(1, "function"), t("("), i(2, "arg1"), t({ "):", "" }),
      t('\t"""'), i(3, "TODO: Docstring."), t({ '"""', "" }),
      t("\t"), i(0, "pass"),
    },
    { condition = line_begin }
  ),

  -- roprop: Read Only Property
  s({ trig = "roprop", name = "roprop", dscr = "Read Only Property" },
    {
      t({ "@property", "" }),
      t("def "), i(1, "name"), t({ "(self):", "" }),
      t("\treturn self._"), f(function(args) return args[1][1] end, { 1 }), i(0),
    },
    { condition = line_begin }
  ),

  -- rwprop: Read write property
  s({ trig = "rwprop", name = "rwprop", dscr = "Read write property" },
    {
      t({ "@property", "" }),
      t("def "), i(1, "name"), t({ "(self):", "" }),
      t('\t"""'), i(2, "Property docstring."), t({ '"""', "" }),
      t("\treturn self._"), f(function(args) return args[1][1] end, { 1 }), t({ "", "" }),
      t({ "", "@" }), f(function(args) return args[1][1] end, { 1 }), t({ ".setter", "" }),
      t("def "), f(function(args) return args[1][1] end, { 1 }), t({ "(self, value):", "" }),
      t("\tself._"), f(function(args) return args[1][1] end, { 1 }), t(" = value"), i(0),
    },
    { condition = line_begin }
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
