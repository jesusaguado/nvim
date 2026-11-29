-- LuaSnip snippets for Python testing and assertions
-- Migrated from UltiSnips: python/testing.snippets
-- PY-005: 8 snippets

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local line_begin = require("luasnip.extras.conditions.expand").line_begin

local M = {}

M.snippets = {
  -- ae: Assert equal
  s({ trig = "ae", name = "ae", dscr = "Assert equal" },
    {
      t("self.assertEqual("), i(1, "first"), t(", "), i(2, "second"), t(")"),
    },
    { condition = line_begin }
  ),

  -- at: Assert True
  s({ trig = "at", name = "at", dscr = "Assert True" },
    {
      t("self.assertTrue("), i(1, "expression"), t(")"),
    },
    { condition = line_begin }
  ),

  -- af: Assert False
  s({ trig = "af", name = "af", dscr = "Assert False" },
    {
      t("self.assertFalse("), i(1, "expression"), t(")"),
    },
    { condition = line_begin }
  ),

  -- aae: Assert almost equal
  s({ trig = "aae", name = "aae", dscr = "Assert almost equal" },
    {
      t("self.assertAlmostEqual("), i(1, "first"), t(", "), i(2, "second"), t(")"),
    },
    { condition = line_begin }
  ),

  -- ar: Assert raises (with conditional comma for arguments)
  s({ trig = "ar", name = "ar", dscr = "Assert raises" },
    {
      t("self.assertRaises("), i(1, "exception"), t(", "), i(2, "func"),
      f(function(args)
        local arg = args[1][1]
        if arg and arg ~= "" then
          return ", " .. arg
        end
        return ""
      end, { 3 }),
      i(3), t(")"),
    },
    { condition = line_begin }
  ),

  -- an: Assert is None
  s({ trig = "an", name = "an", dscr = "Assert is None" },
    {
      t("self.assertIsNone("), i(1, "expression"), t(")"),
    },
    { condition = line_begin }
  ),

  -- ann: Assert is not None
  s({ trig = "ann", name = "ann", dscr = "Assert is not None" },
    {
      t("self.assertIsNotNone("), i(1, "expression"), t(")"),
    },
    { condition = line_begin }
  ),

  -- testcase: pyunit testcase
  s({ trig = "testcase", name = "testcase", dscr = "pyunit testcase" },
    {
      t("class Test"), i(1, "Class"), t("("), i(2, "unittest.TestCase"), t({ "):", "", "" }),
      t('\t"""'), i(3, "Test case docstring."), t({ '"""', "", "" }),
      t({ "\tdef setUp(self):", "" }),
      t("\t\t"), i(4, "pass"), t({ "", "" }),
      t({ "", "\tdef tearDown(self):", "" }),
      t("\t\t"), i(5, "pass"), t({ "", "" }),
      t({ "", "\tdef test_" }), i(6, "name"), t({ "(self):", "" }),
      t("\t\t"), i(0, "pass"),
    },
    { condition = line_begin }
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
