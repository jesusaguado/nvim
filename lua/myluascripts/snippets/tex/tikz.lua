-- LuaSnip snippets for TeX TikZ/tikzcd
-- Migrated from UltiSnips: tex/tikz.snippets
-- TEX-009: 2 snippets

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node
local fmta = require("luasnip.extras.fmt").fmta

local M = {}

M.snippets = {
  -- 2x2 commutative diagram
  s({ trig = "tikz22", name = "tikzcd 2x2", dscr = "Commutative diagram 2x2", wordTrig = true },
    fmta([[
\begin{tikzcd}
	<> & <>\\
	<> & <>
\end{tikzcd}<>]], { i(1, "11"), i(2, "12"), i(3, "21"), i(4, "22"), i(0) })
  ),

  -- tikzcd arrow
  s({ trig = "arrow", name = "tikzcd arrow", dscr = "TikZ-cd arrow", wordTrig = true },
    fmta([[\arrow[<>]{<>}{<>}<>]], { i(1), i(2, "rlud"), i(3, "f"), i(0) })
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
