-- LuaSnip snippets for Python classes and special methods
-- Migrated from UltiSnips: python/classes.snippets
-- PY-002: 10 snippets

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local c = ls.choice_node
local line_begin = require("luasnip.extras.conditions.expand").line_begin

local M = {}

M.snippets = {
  -- class: class with docstrings
  s({ trig = "class", name = "class", dscr = "class with docstrings" },
    {
      t("class "), i(1, "MyClass"), t("("), i(2, "object"), t({ "):", "", "" }),
      t('\t"""'), i(3, "Docstring for class."), t({ '"""', "", "" }),
      t("\tdef __init__(self"), i(4), t({ "):", "" }),
      t('\t\t"""'), i(5, "Initialize instance."), t({ '"""', "" }),
      t("\t\t"), i(0, "pass"),
    },
    { condition = line_begin }
  ),

  -- slotclass: class with __slots__ and docstrings
  s({ trig = "slotclass", name = "slotclass", dscr = "class with __slots__ and docstrings" },
    {
      t("class "), i(1, "MyClass"), t("("), i(2, "object"), t({ "):", "", "" }),
      t('\t"""'), i(3, "Docstring for class."), t({ '"""', "", "" }),
      t("\t__slots__ = ("), i(4), t({ ")", "", "" }),
      t("\tdef __init__(self"), i(5), t({ "):", "" }),
      t('\t\t"""'), i(6, "Initialize instance."), t({ '"""', "" }),
      t("\t\t"), i(0, "pass"),
    },
    { condition = line_begin }
  ),

  -- contain: methods for emulating a container type
  s({ trig = "contain", name = "contain", dscr = "methods for emulating a container type" },
    {
      t({ "def __len__(self):", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t({ "", "def __getitem__(self, key):", "" }),
      t("\t"), i(2, "pass"), t({ "", "" }),
      t({ "", "def __setitem__(self, key, value):", "" }),
      t("\t"), i(3, "pass"), t({ "", "" }),
      t({ "", "def __delitem__(self, key):", "" }),
      t("\t"), i(4, "pass"), t({ "", "" }),
      t({ "", "def __iter__(self):", "" }),
      t("\t"), i(5, "pass"), t({ "", "" }),
      t({ "", "def __reversed__(self):", "" }),
      t("\t"), i(6, "pass"), t({ "", "" }),
      t({ "", "def __contains__(self, item):", "" }),
      t("\t"), i(7, "pass"),
    },
    { condition = line_begin }
  ),

  -- context: context manager methods
  s({ trig = "context", name = "context", dscr = "context manager methods" },
    {
      t({ "def __enter__(self):", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t({ "", "def __exit__(self, exc_type, exc_value, traceback):", "" }),
      t("\t"), i(2, "pass"),
    },
    { condition = line_begin }
  ),

  -- attr: methods for customizing attribute access
  s({ trig = "attr", name = "attr", dscr = "methods for customizing attribute access" },
    {
      t({ "def __getattr__(self, name):", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t({ "", "def __setattr__(self, name, value):", "" }),
      t("\t"), i(2, "pass"), t({ "", "" }),
      t({ "", "def __delattr__(self, name):", "" }),
      t("\t"), i(3, "pass"),
    },
    { condition = line_begin }
  ),

  -- desc: methods implementing descriptors
  s({ trig = "desc", name = "desc", dscr = "methods implementing descriptors" },
    {
      t({ "def __get__(self, instance, owner):", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t({ "", "def __set__(self, instance, value):", "" }),
      t("\t"), i(2, "pass"), t({ "", "" }),
      t({ "", "def __delete__(self, instance):", "" }),
      t("\t"), i(3, "pass"),
    },
    { condition = line_begin }
  ),

  -- cmp: methods implementing rich comparison
  s({ trig = "cmp", name = "cmp", dscr = "methods implementing rich comparison" },
    {
      t({ "def __eq__(self, other):", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t({ "", "def __ne__(self, other):", "" }),
      t("\t"), i(2, "pass"), t({ "", "" }),
      t({ "", "def __lt__(self, other):", "" }),
      t("\t"), i(3, "pass"), t({ "", "" }),
      t({ "", "def __le__(self, other):", "" }),
      t("\t"), i(4, "pass"), t({ "", "" }),
      t({ "", "def __gt__(self, other):", "" }),
      t("\t"), i(5, "pass"), t({ "", "" }),
      t({ "", "def __ge__(self, other):", "" }),
      t("\t"), i(6, "pass"),
    }
  ),

  -- repr: methods implementing string representation
  s({ trig = "repr", name = "repr", dscr = "methods implementing string representation" },
    {
      t({ "def __repr__(self):", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t({ "", "def __str__(self):", "" }),
      t("\t"), i(2, "pass"),
    }
  ),

  -- numeric: methods for emulating a numeric type
  s({ trig = "numeric", name = "numeric", dscr = "methods for emulating a numeric type" },
    {
      t({ "def __add__(self, other):", "" }),
      t("\t"), i(1, "pass"), t({ "", "" }),
      t({ "", "def __sub__(self, other):", "" }),
      t("\t"), i(2, "pass"), t({ "", "" }),
      t({ "", "def __mul__(self, other):", "" }),
      t("\t"), i(3, "pass"), t({ "", "" }),
      t({ "", "def __truediv__(self, other):", "" }),
      t("\t"), i(4, "pass"), t({ "", "" }),
      t({ "", "def __floordiv__(self, other):", "" }),
      t("\t"), i(5, "pass"), t({ "", "" }),
      t({ "", "def __mod__(self, other):", "" }),
      t("\t"), i(6, "pass"), t({ "", "" }),
      t({ "", "def __pow__(self, other):", "" }),
      t("\t"), i(7, "pass"), t({ "", "" }),
      t({ "", "def __and__(self, other):", "" }),
      t("\t"), i(8, "pass"), t({ "", "" }),
      t({ "", "def __or__(self, other):", "" }),
      t("\t"), i(9, "pass"), t({ "", "" }),
      t({ "", "def __xor__(self, other):", "" }),
      t("\t"), i(10, "pass"), t({ "", "" }),
      t({ "", "def __neg__(self):", "" }),
      t("\t"), i(11, "pass"), t({ "", "" }),
      t({ "", "def __pos__(self):", "" }),
      t("\t"), i(12, "pass"), t({ "", "" }),
      t({ "", "def __abs__(self):", "" }),
      t("\t"), i(13, "pass"), t({ "", "" }),
      t({ "", "def __invert__(self):", "" }),
      t("\t"), i(14, "pass"),
    },
    { condition = line_begin }
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
