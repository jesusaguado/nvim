-- LuaSnip snippets for Python headers and entry points
-- Migrated from UltiSnips: python/headers.snippets
-- PY-001: 5 snippets

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local d = ls.dynamic_node
local line_begin = require("luasnip.extras.conditions.expand").line_begin

-- Helper: get visual selection or default
local get_visual = function(args, parent, _, default)
  if #parent.snippet.env.LS_SELECT_RAW > 0 then
    return sn(nil, i(1, parent.snippet.env.LS_SELECT_RAW))
  else
    return sn(nil, i(1, default or ""))
  end
end

local M = {}

M.snippets = {
  -- #!: Python shebang
  s({ trig = "#!", name = "shebang", dscr = "#!/usr/bin/env python" },
    { t({ "#!/usr/bin/env python", "" }), i(0) },
    { condition = line_begin }
  ),

  -- #!2: Python 2 shebang with encoding
  s({ trig = "#!2", name = "shebang2", dscr = "#!/usr/bin/env python2" },
    { t({ "#!/usr/bin/env python2", "# -*- coding: utf-8 -*-", "" }), i(0) },
    { condition = line_begin }
  ),

  -- #!3: Python 3 shebang
  s({ trig = "#!3", name = "shebang3", dscr = "#!/usr/bin/env python3" },
    { t({ "#!/usr/bin/env python3", "" }), i(0) },
    { condition = line_begin }
  ),

  -- utf8: UTF-8 encoding declaration (regex trigger)
  s({ trig = "^# ?[uU][tT][fF]-?8", name = "utf8", dscr = "# encoding: UTF-8", regTrig = true, hidden = true },
    { t({ "# -*- coding: utf-8 -*-", "" }), i(0) },
    { condition = line_begin }
  ),

  -- ifmain: if __name__ == "__main__"
  s({ trig = "ifmain", name = "ifmain", dscr = "if __name__ == '__main__'" },
    {
      t('if __name__ == "__main__":'),
      t({ "", "\t" }),
      d(1, function(args, parent) return get_visual(args, parent, nil, "main()") end),
    },
    { condition = line_begin }
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
