-- LuaSnip snippets for HTML form elements
-- Migrated from UltiSnips: html_minimal.snippets
-- HTML-001: 7 snippets
-- Note: Original had priority -49 (low priority, intended as fallback overrides)

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node

local M = {}

-- Helper: copy text from another node (for ${2:$1} patterns)
local function copy(args)
  return args[1][1] or ""
end

M.snippets = {
  -- id: Simple id attribute
  s({ trig = "id", name = "id attribute", dscr = 'id="..."', priority = 51 },
    {
      t('id="'), i(1), t('"'), i(2),
    }
  ),

  -- idn: id and name attributes (name defaults to id)
  s({ trig = "idn", name = "id+name attributes", dscr = 'id="..." name="..."', priority = 51 },
    {
      t('id="'), i(1), t('" name="'),
      d(2, function(args)
        return sn(nil, { i(1, args[1][1] or "") })
      end, { 1 }),
      t('"'),
    }
  ),

  -- label_and_input: Label with associated input
  s({ trig = "label_and_input", name = "label + input", dscr = "Label with associated input element", priority = 51 },
    {
      t('<label for="'),
      d(2, function(args)
        return sn(nil, { i(1, args[1][1] or "") })
      end, { 1 }),
      t('">'), i(1, "label"), t('</label>'),
      t({ "", '<input type="' }), i(3, "text"), t('" name="'),
      d(4, function(args)
        return sn(nil, { i(1, args[1][1] or "") })
      end, { 2 }),
      t('"'),
      c(5, {
        sn(nil, { t(' id="'), d(1, function(args) return sn(nil, { i(1, args[1][1] or "") }) end, { 2 }), t('"') }),
        t(""),
      }),
      t(' value="'), i(6), t('" />'), i(7),
    }
  ),

  -- input: Input element
  s({ trig = "input", name = "input element", dscr = "<input> element", priority = 51 },
    {
      t('<input type="'), i(1, "text"), t('" value="'), i(2), t('" name="'), i(3), t('"'),
      c(4, {
        sn(nil, { t(' id="'), d(1, function(args) return sn(nil, { i(1, args[1][1] or "") }) end, { 3 }), t('"') }),
        t(""),
      }),
      t('/>'), i(5),
    }
  ),

  -- submit: Submit button
  s({ trig = "submit", name = "submit button", dscr = '<input type="submit">', priority = 51 },
    {
      t('<input type="submit" value="'), i(1), t('" '), i(2), t('/>'), i(3),
    }
  ),

  -- textarea: Textarea element
  s({ trig = "textarea", name = "textarea element", dscr = "<textarea> element", priority = 51 },
    {
      t('<textarea name="'), i(1), t('"'),
      c(2, {
        sn(nil, { t(' id="'), i(1), t('"') }),
        t(""),
      }),
      t('>'), i(3), t('</textarea>'),
    }
  ),

  -- img: Image element
  s({ trig = "img", name = "image element", dscr = "<img> element", priority = 51 },
    {
      t('<img src="'), i(1), t('"'),
      c(2, {
        sn(nil, { t(' alt="'), i(1), t('"') }),
        t(""),
      }),
      t('/>'),
    }
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
