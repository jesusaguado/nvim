-- LuaSnip snippets for TeX formatting
-- Migrated from UltiSnips: tex/formatting.snippets
-- TEX-006: 69 snippets

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local d = ls.dynamic_node
local fmta = require("luasnip.extras.fmt").fmta

-- Helper: get visual selection or empty insert node
local get_visual = function(args, parent)
  if #parent.snippet.env.LS_SELECT_RAW > 0 then
    return sn(nil, i(1, parent.snippet.env.LS_SELECT_RAW))
  else
    return sn(nil, i(1))
  end
end

local M = {}

M.snippets = {
  -- Text styles
  s({ trig = "bf", name = "bold", dscr = "Bold text", wordTrig = false },
    fmta([[\textbf{<>}<>]], { d(1, get_visual), i(0) })
  ),

  s({ trig = "mbf", name = "mathbf", dscr = "Bold math", wordTrig = false },
    fmta([[\mathbf{<>}<>]], { d(1, get_visual), i(0) })
  ),

  s({ trig = "tt", name = "typetext", dscr = "Typewriter text", wordTrig = false },
    fmta([[\texttt{<>}<>]], { d(1, get_visual), i(0) })
  ),

  s({ trig = "it", name = "italic", dscr = "Italic text", wordTrig = false },
    fmta([[\textit{<>}<>]], { d(1, get_visual), i(0) })
  ),

  s({ trig = "un", name = "underline", dscr = "Underline text", wordTrig = false },
    fmta([[\underline{<>}<>]], { d(1, get_visual), i(0) })
  ),

  s({ trig = "rm", name = "roman", dscr = "Roman text", wordTrig = false },
    fmta([[\rm{<>}<>]], { d(1, get_visual), i(0) })
  ),

  s({ trig = "itm", name = "item", dscr = "List item", wordTrig = false },
    fmta([[\item <>]], { d(1, get_visual) })
  ),

  -- Math styles
  s({ trig = "conj", name = "conjugation", dscr = "Overline/conjugation" },
    fmta([[\overline{<>}<>]], { i(1, "z"), i(0) })
  ),

  s({ trig = "cal", name = "caligraphic", dscr = "Caligraphic font", wordTrig = false },
    fmta([[\mathcal{<>}<>]], { i(1, "cal"), i(0) })
  ),

  s({ trig = "til", name = "tilde", dscr = "Tilde accent", wordTrig = false },
    fmta([[\tilde{<>}<>]], { i(1), i(0) })
  ),

  s({ trig = "bb", name = "blackboard", dscr = "Blackboard bold", wordTrig = false },
    fmta([[\mathbb{<>}<>]], { i(1, "cal"), i(0) })
  ),

  s({ trig = "fk", name = "mathfrak", dscr = "Fraktur font", wordTrig = false },
    fmta([[\mathfrak{<>}<>]], { i(1, "cal"), i(0) })
  ),

  s({ trig = "tr", name = "trace", dscr = "Trace", wordTrig = false },
    fmta([[\trace{<>}<>]], { i(1, "cal"), i(0) })
  ),

  s({ trig = "vec", name = "vector", dscr = "Vector arrow", wordTrig = false },
    fmta([[\vec{<>}<>]], { i(1), i(0) })
  ),

  s({ trig = "hat", name = "hat", dscr = "Hat accent", wordTrig = false },
    fmta([[\hat{<>}<>]], { i(1), i(0) })
  ),

  s({ trig = "dot", name = "dot", dscr = "Dot accent", wordTrig = false },
    fmta([[\dot{<>}<>]], { i(1), i(0) })
  ),

  -- Colors and annotations
  s({ trig = "can", name = "cancel", dscr = "Cancel" },
    fmta([[\cancel{<>}<>]], { i(1), i(0) })
  ),

  s({ trig = "canto", name = "cancelto", dscr = "Cancel to value" },
    fmta([[\cancelto{<>}{<>}<>]], { i(1, "zero"), i(2, "thing"), i(0) })
  ),

  s({ trig = "red", name = "red", dscr = "Red colored text" },
    fmta([[\textcolor{red}{<>}<>]], { i(1), i(0) })
  ),

  s({ trig = "oset", name = "overset", dscr = "Overset" },
    fmta([[\overset{<>}{<>} <>]], { i(1, "overtext"), i(2, "word"), i(0) })
  ),

  s({ trig = "ora", name = "over right arrow", dscr = "Over right arrow" },
    fmta([[\overset{<>}{\rightarrow} <>]], { i(1), i(0) })
  ),

  s({ trig = "ura", name = "under right arrow", dscr = "Under right arrow" },
    fmta([[\underset{<>}{\rightarrow}<>]], { i(1, "n"), i(0) })
  ),

  s({ trig = "ub", name = "underbrace", dscr = "Underbrace", wordTrig = false },
    fmta([[\underbrace{<>}_{<>}]], { i(1, "word"), i(2, "under") })
  ),

  s({ trig = "txt", name = "text", dscr = "Text in math mode", wordTrig = false },
    fmta([[\text{<>}]], { i(1) })
  ),

  s({ trig = "...", name = "dots", dscr = "Ellipsis", wordTrig = false },
    t("\\dots")
  ),

  s({ trig = "cinf", name = "C infinity", dscr = "Class infinity", wordTrig = false },
    t("C^{\\infty}")
  ),

  s({ trig = "one", name = "identity", dscr = "Identity bold", wordTrig = false },
    fmta([[\one{<>}<>]], { i(1), i(0) })
  ),

  s({ trig = "quo", name = "quote", dscr = "LaTeX quotes", wordTrig = false },
    fmta([[``<>''<>]], { i(1), i(0) })
  ),

  -- Escaped characters
  s({ trig = "SS", name = "dollar", dscr = "Dollar sign", wordTrig = false },
    t("\\$")
  ),

  s({ trig = "pc", name = "percent", dscr = "Percent sign", wordTrig = false },
    t("\\%")
  ),

  s({ trig = "aa", name = "ampersand", dscr = "Ampersand", wordTrig = false },
    t("\\&")
  ),

  s({ trig = "eu", name = "euro", dscr = "Euro symbol", wordTrig = false },
    t("\\euro{}")
  ),

  s({ trig = "tex", name = "texorpdfstring", dscr = "TeX or PDF string", wordTrig = false },
    fmta([[\texorpdfstring{<>}{<>}<>]], { i(1, "code"), i(2, "literal"), i(0) })
  ),

  s({ trig = "delbar", name = "delbar", dscr = "Bar partial", wordTrig = false },
    t("\\bar{\\partial}")
  ),

  s({ trig = "dz", name = "dz", dscr = "dz power", wordTrig = false },
    fmta([[\d z^{<>}<>]], { i(1), i(0) })
  ),

  s({ trig = "dzb", name = "dzbar", dscr = "dz bar power", wordTrig = false },
    fmta([[\d \bar{z}^{<>}<>]], { i(1), i(0) })
  ),

  -- Text expansions
  s({ trig = "wrt", name = "with respect to", dscr = "with respect to", wordTrig = false },
    t("with respect to")
  ),

  s({ trig = "mgmt", name = "management", dscr = "management", wordTrig = false },
    t("management")
  ),

  s({ trig = "mfd", name = "manifold", dscr = "manifold", wordTrig = false },
    t("manifold")
  ),

  s({ trig = "cx", name = "complex", dscr = "complex", wordTrig = false },
    t("complex")
  ),

  s({ trig = "kh", name = "kahler", dscr = "kahler lowercase", wordTrig = false },
    t("kähler")
  ),

  s({ trig = "Kh", name = "Kahler", dscr = "Kahler capitalized", wordTrig = false },
    t("Kähler")
  ),

  s({ trig = "coh", name = "cohomology", dscr = "cohomology", wordTrig = false },
    t("cohomology")
  ),

  s({ trig = "hol", name = "holomorph", dscr = "holomorph", wordTrig = false },
    t("holomorph")
  ),

  s({ trig = "top", name = "topolog", dscr = "topolog", wordTrig = false },
    t("topolog")
  ),
}

M.autosnippets = {
  -- Check accent (keyboard shortcut)
  s({ trig = "„", name = "check", dscr = "Check accent", wordTrig = false },
    fmta([[\check{<>}<>]], { i(1), i(0) })
  ),

  -- Keyboard shortcut calligraphic letters
  s({ trig = "¶", name = "mathbb R", dscr = "Real numbers", wordTrig = false },
    t("\\mathbb{R}")
  ),

  s({ trig = "¢", name = "mathbb C", dscr = "Complex numbers", wordTrig = false },
    t("\\mathbb{C}")
  ),

}

return M.snippets, M.autosnippets
