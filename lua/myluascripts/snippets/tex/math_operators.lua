-- LuaSnip snippets for TeX math operators
-- Migrated from UltiSnips: tex/math_operators.snippets
-- TEX-003: 51 snippets (sets, arrows, operators, limits, calculus)

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep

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
  ---------------------
  -- SET OPERATIONS --
  ---------------------

  -- sub: subset
  s({ trig = "sub", name = "subset", dscr = "Subset symbol" },
    t("\\subset")
  ),

  -- inn: in
  s({ trig = "inn", name = "in", dscr = "Element of" },
    t("\\in")
  ),

  -- nn: cap (intersection)
  s({ trig = "nn", name = "cap", dscr = "Intersection" },
    t("\\cap")
  ),

  -- suu: sqcup (disjoint union)
  s({ trig = "suu", name = "sqcup", dscr = "Disjoint union" },
    t("\\sqcup")
  ),

  -- uu: cup (union)
  s({ trig = "uu", name = "cup", dscr = "Union" },
    t("\\cup")
  ),

  -- UU: bigcup
  s({ trig = "UU", name = "bigcup", dscr = "Big union" },
    fmta([[\bigcup_{<>}^{<>}<>]], { i(1, "i \\in I"), i(2), i(0) })
  ),

  -- sUU: bigsqcup
  s({ trig = "sUU", name = "bigsqcup", dscr = "Big disjoint union" },
    fmta([[\bigsqcup_{<>}^{<>}<>]], { i(1, "i \\in I"), i(2), i(0) })
  ),

  -- NN: bigcap
  s({ trig = "NN", name = "bigcap", dscr = "Big intersection" },
    fmta([[\bigcap_{<>} <>]], { i(1, "i \\in I"), i(0) })
  ),

  ---------------------
  -- BASIC OPERATORS --
  ---------------------

  -- act: group action
  s({ trig = "act", name = "acts", dscr = "Group action" },
    t("\\acts")
  ),

  -- ·: cdot (in-word)
  s({ trig = "·", name = "cdot", dscr = "Center dot", wordTrig = false },
    fmta([[\cdot <>]], { i(0) })
  ),

  -- xx: times (cross product)
  s({ trig = "xx", name = "times", dscr = "Cross/times" },
    t("\\times")
  ),

  -- o+: oplus (direct sum, in-word)
  s({ trig = "o+", name = "oplus", dscr = "Direct sum", wordTrig = false },
    t("\\oplus")
  ),

  -- Op: bigoplus (in-word)
  s({ trig = "Op", name = "bigoplus", dscr = "Big direct sum", wordTrig = false },
    t("\\bigoplus")
  ),

  -- osum: bigoplus with bounds (in-word)
  s({ trig = "osum", name = "bigoplus sum", dscr = "Big direct sum with bounds", wordTrig = false },
    fmta([[\bigoplus_{<>}^{<>}<>]], { i(1, "i=1"), i(2, "N"), i(0) })
  ),

  -- op: oplus (in-word)
  s({ trig = "op", name = "oplus", dscr = "Direct sum", wordTrig = false },
    t("\\oplus")
  ),

  -- ox: otimes (tensor product, in-word)
  s({ trig = "ox", name = "otimes", dscr = "Tensor product", wordTrig = false },
    t("\\otimes")
  ),

  -- Ox: bigotimes (in-word)
  s({ trig = "Ox", name = "bigotimes", dscr = "Big tensor product", wordTrig = false },
    t("\\bigotimes")
  ),

  -- wdg: wedge (in-word)
  s({ trig = "wdg", name = "wedge", dscr = "Wedge product", wordTrig = false },
    t("\\wedge")
  ),

  --------------
  -- CALCULUS --
  --------------

  -- sum: summation
  s({ trig = "sum", name = "sum", dscr = "Summation" },
    fmta([[\sum_{<>}^{<>} <>]], { i(1, "n=1"), i(2, "\\infty"), i(3, "a_n z^n") })
  ),

  -- int: integral
  s({ trig = "int", name = "integral", dscr = "Integral" },
    fmta([[\int_{<>}^{<>}<>]], { i(1), i(2), i(0) })
  ),

  -- taylor: Taylor series
  s({ trig = "taylor", name = "taylor", dscr = "Taylor series" },
    fmta([[\sum_{<>=<>}^{<>} <> (x-a)^<> <>]], { i(1, "k"), i(2, "0"), i(3, "\\infty"), i(4, "c_k"), rep(1), i(0) })
  ),

  -- lim: limit
  s({ trig = "lim", name = "limit", dscr = "Limit" },
    fmta([[\lim_{<> \to <>}]], { i(1, "n"), i(2, "\\infty") })
  ),

  -- limsup: limit supremum
  s({ trig = "limsup", name = "limsup", dscr = "Limit supremum" },
    fmta([[\limsup_{<> \to <>}]], { i(1, "n"), i(2, "\\infty") })
  ),

  -- prod: product
  s({ trig = "prod", name = "product", dscr = "Product" },
    fmta([[\prod_{<>}^{<>} <> <>]], { i(1, "n=1"), i(2, "\\infty"), d(3, get_visual), i(0) })
  ),

  -- par: partial derivative
  s({ trig = "par", name = "partial", dscr = "Partial derivative" },
    fmta([[\frac{\partial <>}{\partial <>} <>]], { i(1, "V"), i(2, "x"), i(0) })
  ),

  -- der: derivative
  s({ trig = "der", name = "derivative", dscr = "Derivative (d/dx)" },
    fmta([[\frac{\d <>}{\d <>} <>]], { i(1, "V"), i(2, "x"), i(0) })
  ),

  -- inf: infinity (in-word)
  s({ trig = "inf", name = "infty", dscr = "Infinity", wordTrig = false },
    t("\\infty")
  ),

  -------------------------
  -- LOGIC AND RELATIONS --
  -------------------------

  -- imp: implies
  s({ trig = "imp", name = "implies", dscr = "Implies arrow" },
    t("\\implies")
  ),

  -- =<: implied by
  s({ trig = "=<", name = "impliedby", dscr = "Implied by" },
    t("\\impliedby")
  ),

  -- iff: if and only if
  s({ trig = "iff", name = "iff", dscr = "If and only if" },
    t("\\iff")
  ),

  -- º: composition (in-word)
  s({ trig = "º", name = "circ", dscr = "Composition", wordTrig = false },
    t("\\circ")
  ),

  -- ==: aligned equals
  s({ trig = "==", name = "aligned eq", dscr = "Aligned equals" },
    fmta([[&= <> \\]], { i(1) })
  ),

  -- !=: not equal
  s({ trig = "!=", name = "neq", dscr = "Not equal" },
    t("\\neq")
  ),

  -- s=: simeq
  s({ trig = "s=", name = "simeq", dscr = "Similar/equivalent" },
    t("\\simeq")
  ),

  -- <!: normal subgroup
  s({ trig = "<!", name = "triangleleft", dscr = "Normal subgroup" },
    t("\\triangleleft")
  ),

  -- !>: mapsto
  s({ trig = "!>", name = "mapsto", dscr = "Maps to" },
    t("\\mapsto")
  ),

  -- lll: ell
  s({ trig = "lll", name = "ell", dscr = "Ell (script l)" },
    t("\\ell")
  ),

  ------------
  -- ARROWS --
  ------------

  -- ra: rightarrow
  s({ trig = "ra", name = "rightarrow", dscr = "Right arrow" },
    t("\\rightarrow")
  ),

  -- lra: leftrightarrow
  s({ trig = "lra", name = "leftrightarrow", dscr = "Left-right arrow" },
    t("\\leftrightarrow")
  ),

  -- rra: rightrightarrows
  s({ trig = "rra", name = "rightrightarrows", dscr = "Double right arrows" },
    t("\\rightrightarrows")
  ),

  -- hra: hookrightarrow
  s({ trig = "hra", name = "hookrightarrow", dscr = "Hook right arrow (injection)" },
    t("\\hookrightarrow")
  ),

  -- tra: twoheadrightarrow
  s({ trig = "tra", name = "twoheadrightarrow", dscr = "Two head right arrow (surjection)" },
    t("\\twoheadrightarrow")
  ),

  -- la: leftarrow
  s({ trig = "la", name = "leftarrow", dscr = "Left arrow" },
    t("\\leftarrow")
  ),

  -- lrw: leftrightarrow (alias)
  s({ trig = "lrw", name = "leftrightarrow", dscr = "Left-right arrow" },
    t("\\leftrightarrow")
  ),
}

M.autosnippets = {
  -- ooo: \infty (auto, in-word)
  s({ trig = "ooo", name = "infty", dscr = "Infinity (auto)", wordTrig = false },
    t("\\infty")
  ),

  -- €: exists (auto, in-word)
  s({ trig = "€", name = "exists", dscr = "Exists quantifier", wordTrig = false },
    t("\\exists")
  ),

  -- ¬: contradiction (auto, in-word)
  s({ trig = "¬", name = "lrcorner", dscr = "Contradiction", wordTrig = false },
    t("\\lrcorner")
  ),

  -- <=: leq (auto)
  s({ trig = "<=", name = "leq", dscr = "Less than or equal" },
    t("\\leq")
  ),

  -- >=: geq (auto)
  s({ trig = ">=", name = "geq", dscr = "Greater than or equal" },
    t("\\geq")
  ),

  -- <! (auto): already in regular snippets, but original has Aw flag
  -- Note: triangleleft is also included above; this is the auto version
  s({ trig = "<!", name = "triangleleft", dscr = "Normal subgroup (auto)" },
    t("\\triangleleft")
  ),

  -- !> (auto): mapsto - original has Aw flag
  s({ trig = "!>", name = "mapsto", dscr = "Maps to (auto)" },
    t("\\mapsto")
  ),

  -- lll: ell (auto) - original has Aw flag
  s({ trig = "lll", name = "ell", dscr = "Ell (script l, auto)" },
    t("\\ell")
  ),

  ---------------------------
  -- REGEX-BASED SNIPPETS --
  ---------------------------

  -- Math function prefix: sin, cos, etc -> \sin, \cos, etc
  -- Original: '(?<!\\)(sin|cos|arccot|cot|csc|ln|log|exp|star|perp)' rw
  s({ trig = "([^\\])(arccot)", name = "arccot", dscr = "Arc cotangent", regTrig = true },
    f(function(_, snip) return snip.captures[1] .. "\\arccot" end)
  ),

  s({ trig = "([^\\])(cot)", name = "cot", dscr = "Cotangent function", regTrig = true },
    f(function(_, snip) return snip.captures[1] .. "\\cot" end)
  ),

  s({ trig = "([^\\])(csc)", name = "csc", dscr = "Cosecant function", regTrig = true },
    f(function(_, snip) return snip.captures[1] .. "\\csc" end)
  ),

  s({ trig = "([^\\])(ln)", name = "ln", dscr = "Natural log", regTrig = true },
    f(function(_, snip) return snip.captures[1] .. "\\ln" end)
  ),

  s({ trig = "([^\\])(exp)", name = "exp", dscr = "Exponential", regTrig = true },
    f(function(_, snip) return snip.captures[1] .. "\\exp" end)
  ),

  s({ trig = "([^\\])(star)", name = "star", dscr = "Star operator", regTrig = true },
    f(function(_, snip) return snip.captures[1] .. "\\star" end)
  ),

  s({ trig = "([^\\])(perp)", name = "perp", dscr = "Perpendicular", regTrig = true },
    f(function(_, snip) return snip.captures[1] .. "\\perp" end)
  ),

  -- Inverse: foobarinvs -> foobar^{-1}
  -- Original: "(\d|\w)+invs" Awr
  s({ trig = "([%w]+)invs", name = "inverse", dscr = "Inverse superscript", regTrig = true },
    f(function(_, snip) return snip.captures[1] .. "^{-1}" end)
  ),
}

return M.snippets, M.autosnippets
