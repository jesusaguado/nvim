-- LuaSnip snippets for Python miscellaneous (docstrings, imports, brackets)
-- Migrated from UltiSnips: python/misc.snippets
-- PY-006: 10 snippets

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local sn = ls.snippet_node
local line_begin = require("luasnip.extras.conditions.expand").line_begin

local M = {}

-- Helper: get directory and file name for pocoo-style docstring
local function get_dir_and_file_name()
  local cwd = vim.fn.getcwd()
  local dir = vim.fn.fnamemodify(cwd, ":t")
  local file = vim.fn.expand("%:t:r")
  return dir .. "." .. file
end

M.snippets = {
  -- from: from module import name
  s({ trig = "from", name = "from", dscr = "from module import name" },
    {
      t("from "), i(1, "module"), t(" import "), i(2, "Stuff"), i(0),
    },
    { condition = line_begin }
  ),

  -- ": triple quoted string (double quotes)
  s({ trig = '"', name = '"""', dscr = "triple quoted string (double quotes)" },
    {
      t({ '"""', "" }),
      i(1, "doc"), t({ "", "" }),
      t('"""'), i(0),
    },
    { condition = line_begin }
  ),

  -- ': triple quoted string (single quotes)
  s({ trig = "'", name = "'''", dscr = "triple quoted string (single quotes)" },
    {
      t({ "'''", "" }),
      i(1, "doc"), t({ "", "" }),
      t("'''"), i(0),
    },
    { condition = line_begin }
  ),

  -- doc: doc block (triple quotes)
  s({ trig = "doc", name = "doc", dscr = "doc block (triple quotes)" },
    {
      t('"""'), i(1, "doc"), t('"""'), i(0),
    }
  ),

  -- pmdoc: pocoo style module doc string
  s({ trig = "pmdoc", name = "pmdoc", dscr = "pocoo style module doc string" },
    {
      t({ "# -*- coding: utf-8 -*-", "" }),
      t({ '"""', "" }),
      t("\t"), f(function() return get_dir_and_file_name() end, {}), t({ "", "" }),
      t("\t"), f(function() return string.rep("~", #get_dir_and_file_name()) end, {}), t({ "", "" }),
      t({ "", "" }),
      t("\t"), i(1, "DESCRIPTION"), t({ "", "" }),
      t({ "", "" }),
      t("\t:copyright: (c) "), f(function() return os.date("%Y") end, {}), t(" by "), i(2, "YOUR_NAME"), t({ ".", "" }),
      t("\t:license: "), i(3, "LICENSE_NAME"), t({ ", see LICENSE for more details.", "" }),
      t({ '"""', "" }),
      i(0),
    },
    { condition = line_begin }
  ),

  -- (): parenthesis
  s({ trig = "()", name = "()", dscr = "parenthesis", wordTrig = false },
    {
      t("("), i(1), t(")"), i(0),
    }
  ),

  -- "": double quotes
  s({ trig = '""', name = '""', dscr = "double quotes", wordTrig = false },
    {
      t('"'), i(1), t('"'), i(0),
    }
  ),

  -- {}: curly bracket
  s({ trig = "{}", name = "{}", dscr = "curly bracket", wordTrig = false },
    {
      t("{"), i(1), t("}"), i(0),
    }
  ),

  -- []: square bracket
  s({ trig = "[]", name = "[]", dscr = "square bracket", wordTrig = false },
    {
      t("["), i(1), t("]"), i(0),
    }
  ),

  -- '': single quotes
  s({ trig = "''", name = "''", dscr = "single quotes", wordTrig = false },
    {
      t("'"), i(1), t("'"), i(0),
    }
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
