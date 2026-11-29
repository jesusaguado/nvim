-- LuaSnip snippets for TeX math basics
-- Migrated from UltiSnips: tex/math_basic.snippets
-- TEX-002: 24 snippets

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
  -- im: inline math
  s({ trig = "im", name = "inline math", dscr = "Inline math $...$" },
    fmta([[$<>$<>]], { i(1), i(0) })
  ),

  -- dm: display math
  s({ trig = "dm", name = "display math", dscr = "Display math \\[...\\]" },
    fmta([[
\[
	<>
\]
<>
]], { d(1, get_visual), i(0) })
  ),

  -- frac: fraction
  s({ trig = "frac", name = "fraction", dscr = "Fraction" },
    fmta([[\frac{<>}{<>}<>]], { i(1, "num"), i(2, "den"), i(0) })
  ),

  -- ss: superscript (in-word)
  s({ trig = "ss", name = "superscript", dscr = "Superscript", wordTrig = false },
    fmta([[^{<>}<>]], { i(1), i(0) })
  ),

  -- _: subscript (in-word)
  s({ trig = "_", name = "subscript", dscr = "Subscript", wordTrig = false },
    fmta([[_{<>}<>]], { i(1), i(0) })
  ),

  -- sqr: square root (in-word)
  s({ trig = "sqr", name = "sqrt", dscr = "Square root", wordTrig = false },
    fmta([[\sqrt{<>}<>]], { d(1, get_visual), i(0) })
  ),

  -- sqrn: nth root (in-word)
  s({ trig = "sqrn", name = "nthroot", dscr = "Nth root", wordTrig = false },
    fmta([[\sqrt[<>]{<>}<>]], { i(1), d(2, get_visual), i(0) })
  ),

  -- ceil: ceiling
  s({ trig = "ceil", name = "ceil", dscr = "Ceiling brackets" },
    fmta([[\left\lceil <> \right\rceil <>]], { i(1), i(0) })
  ),

  -- floor: floor
  s({ trig = "floor", name = "floor", dscr = "Floor brackets" },
    fmta([[\left\lfloor <> \right\rfloor<>]], { i(1), i(0) })
  ),

  -- pmat: pmatrix
  s({ trig = "pmat", name = "pmatrix", dscr = "Parenthesis matrix" },
    fmta([[\begin{pmatrix} <> \end{pmatrix}<>]], { i(1), i(0) })
  ),

  -- bmat: bmatrix
  s({ trig = "bmat", name = "bmatrix", dscr = "Bracket matrix" },
    fmta([[\begin{bmatrix} <> \end{bmatrix}<>]], { i(1), i(0) })
  ),

  -- lr: left( right) (in-word)
  s({ trig = "lr", name = "left/right paren", dscr = "Left/right parentheses", wordTrig = false },
    fmta([[\left( <> \right)<>]], { d(1, get_visual), i(0) })
  ),

  -- lr(: left( right) (in-word)
  s({ trig = "lr(", name = "left/right paren", dscr = "Left/right parentheses", wordTrig = false },
    fmta([[\left( <> \right)<>]], { d(1, get_visual), i(0) })
  ),

  -- lrn: left| right| (in-word)
  s({ trig = "lrn", name = "left/right abs", dscr = "Left/right absolute value", wordTrig = false },
    fmta([[\left| <> \right|<>]], { d(1, get_visual), i(0) })
  ),

  -- lrnn: left|| right|| (in-word)
  s({ trig = "lrnn", name = "left/right norm", dscr = "Left/right norm", wordTrig = false },
    fmta([[\left\| <> \right\|<>]], { d(1, get_visual), i(0) })
  ),

  -- lrb: left\{ right\} (in-word)
  s({ trig = "lrb", name = "left/right brace", dscr = "Left/right braces", wordTrig = false },
    fmta([[\left\{ <> \right\}<>]], { d(1, get_visual), i(0) })
  ),

  -- lr[: left[ right] (in-word)
  s({ trig = "lr[", name = "left/right bracket", dscr = "Left/right square brackets", wordTrig = false },
    fmta([[\left[ <> \right]<>]], { d(1, get_visual), i(0) })
  ),

  -- lr<: left< right> (in-word)
  s({ trig = "lr<", name = "left/right angle", dscr = "Left/right angle brackets", wordTrig = false },
    fmta([[\left<< <> \right>> <>]], { d(1, get_visual), i(0) })
  ),

  -- (): parenthesis (in-word)
  s({ trig = "()", name = "parentheses", dscr = "Simple parentheses", wordTrig = false },
    fmta([[(<>)<>]], { i(1), i(0) })
  ),

  -- ||: absolute value (in-word)
  s({ trig = "||", name = "abs bars", dscr = "Vertical bars", wordTrig = false },
    fmta([[|<>|<>]], { i(1), i(0) })
  ),

  -- []: square brackets (in-word)
  s({ trig = "[]", name = "brackets", dscr = "Square brackets", wordTrig = false },
    fmta([=[[<>]<>]=], { i(1), i(0) })
  ),

  -- {}: curly braces (in-word)
  s({ trig = "{}", name = "braces", dscr = "Curly braces", wordTrig = false },
    fmta([[{<>}<>]], { i(1), i(0) })
  ),

  -- compl: complement (in-word)
  s({ trig = "compl", name = "complement", dscr = "Complement superscript", wordTrig = false },
    t("^{c}")
  ),

  -- rij: sequence notation (in-word)
  s({ trig = "rij", name = "sequence", dscr = "Sequence (x_n)_{n∈N}", wordTrig = false },
    fmta([[(${<>}_${<>})_{${<>}\in${<>}}<>]], { i(1, "x"), i(2, "n"), i(3, "n"), i(4, "\\N"), i(0) })
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
