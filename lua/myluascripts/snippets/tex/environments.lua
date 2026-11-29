-- LuaSnip snippets for TeX environments
-- Migrated from UltiSnips: tex/environments.snippets
-- TEX-001: 34 snippets

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local fmta = require("luasnip.extras.fmt").fmta
local rep = require("luasnip.extras").rep
local line_begin = require("luasnip.extras.conditions.expand").line_begin

-- Helper: get visual selection or empty insert node
local get_visual = function(args, parent)
  if #parent.snippet.env.LS_SELECT_RAW > 0 then
    return sn(nil, i(1, parent.snippet.env.LS_SELECT_RAW))
  else
    return sn(nil, i(1))
  end
end

-- Helper: convert text to slug (replace non-word chars with dashes)
local function to_slug(args)
  local text = args[1][1] or ""
  return text:gsub("%W+", "-"):gsub("^-+", ""):gsub("-+$", "")
end

local M = {}

M.snippets = {
  -- beg: generic begin/end environment
  s({ trig = "beg", name = "begin/end", dscr = "begin{} / end{}", wordTrig = false },
    fmta([[
\begin{<>}
	<>
\end{<>}
]], { i(1), d(2, get_visual), rep(1) }),
    { condition = line_begin }
  ),

  -- cnt: center environment
  s({ trig = "cnt", name = "center", dscr = "Center", wordTrig = false },
    fmta([[
\begin{center}
	<>
\end{center}
]], { d(1, get_visual) }),
    { condition = line_begin }
  ),

  -- desc: description environment
  s({ trig = "desc", name = "description", dscr = "Description", wordTrig = false },
    fmta([[
\begin{description}
	\item[<>] <>
\end{description}
]], { d(1, get_visual), i(0) }),
    { condition = line_begin }
  ),

  -- lem: lemma environment
  s({ trig = "lem", name = "lemma", dscr = "Lemma", wordTrig = false },
    fmta([[
\begin{lem}
	<>
\end{lem}
]], { d(1, get_visual) }),
    { condition = line_begin }
  ),

  -- prop: proposition environment
  s({ trig = "prop", name = "proposition", dscr = "Proposition", wordTrig = false },
    fmta([[
\begin{prop}[<>]
	<>
\end{prop}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- thm: theorem environment
  s({ trig = "thm", name = "theorem", dscr = "Theorem", wordTrig = false },
    fmta([[
\begin{thm}[<>]
	<>
\end{thm}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- conjecture: conjecture environment
  s({ trig = "conjecture", name = "conjecture", dscr = "Conjecture", wordTrig = false },
    fmta([[
\begin{conjecture}[<>]
	<>
\end{conjecture}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- post: postulate environment
  s({ trig = "post", name = "postulate", dscr = "Postulate", wordTrig = false },
    fmta([[
\begin{postulate}[<>]
	<>
\end{postulate}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- proof: proof environment
  s({ trig = "proof", name = "proof", dscr = "Proof", wordTrig = false },
    fmta([[
\begin{proof}
	<>
\end{proof}
]], { d(1, get_visual) }),
    { condition = line_begin }
  ),

  -- dfn: definition environment
  s({ trig = "dfn", name = "definition", dscr = "Definition", wordTrig = false },
    fmta([[
\begin{dfn}[<>]
	<>
\end{dfn}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- nte: note environment
  s({ trig = "nte", name = "note", dscr = "Note", wordTrig = false },
    fmta([[
\begin{note}[<>]
	<>
\end{note}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- prob: problem environment
  s({ trig = "prob", name = "problem", dscr = "Problem", wordTrig = false },
    fmta([[
\begin{problem}[<>]
	<>
\end{problem}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- corl: corollary environment
  s({ trig = "corl", name = "corollary", dscr = "Corollary", wordTrig = false },
    fmta([[
\begin{cor}[<>]
	<>
\end{cor}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- example: example environment
  s({ trig = "example", name = "example", dscr = "Example", wordTrig = false },
    fmta([[
\begin{example}[<>]
	<>
\end{example}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- notion: notation environment
  s({ trig = "notion", name = "notation", dscr = "Notation", wordTrig = false },
    fmta([[
\begin{notation}[<>]
	<>
\end{notation}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- conc: conclusion environment
  s({ trig = "conc", name = "conclusion", dscr = "Conclusion", wordTrig = false },
    fmta([[
\begin{conclusion}[<>]
	<>
\end{conclusion}
]], { i(1), d(2, get_visual) }),
    { condition = line_begin }
  ),

  -- fig: figure environment
  s({ trig = "fig", name = "figure", dscr = "Figure environment", wordTrig = false },
    fmta([[
\begin{figure}[<>]
\centering
<>
\end{figure}
<>
]], { i(1, "htpb"), i(2), i(0) }),
    { condition = line_begin }
  ),

  -- graph: includegraphics with caption and label
  s({ trig = "graph", name = "includegraphics", dscr = "Include graphics", wordTrig = false },
    fmta([[
	\includegraphics[width=<>\textwidth]{figs/<>}
	\caption{<>}
	\label{fig:<>}
]], {
      i(1, "0.8"),
      i(2, "image.png"),
      d(3, function(args) return sn(nil, i(1, args[1][1])) end, { 2 }),
      f(to_slug, { 2 }),
    }),
    { condition = line_begin }
  ),

  -- subfig: subfigure environment
  s({ trig = "subfig", name = "subfigure", dscr = "Subfigure environment", wordTrig = false },
    fmta([[
\begin{subfigure}{<>\textwidth}
	\includegraphics[width=1.0\textwidth]{figs/<>}
	\caption{<>}
	\label{subfig:<>}
\end{subfigure}
]], {
      i(1, "0.4"),
      i(2, "image.png"),
      d(3, function(args) return sn(nil, i(1, args[1][1])) end, { 2 }),
      f(to_slug, { 2 }),
    }),
    { condition = line_begin }
  ),

  -- enum: enumerate environment
  s({ trig = "enum", name = "enumerate", dscr = "Enumerate", wordTrig = false },
    fmta([[
\begin{enumerate}
\item <>
\end{enumerate}
]], { d(1, get_visual) }),
    { condition = line_begin }
  ),

  -- -: item (word trigger)
  s({ trig = "-", name = "item", dscr = "List item" },
    t("\\item")
  ),

  -- item: itemize environment
  s({ trig = "item", name = "itemize", dscr = "Itemize", wordTrig = false },
    fmta([[
\begin{itemize}
\item <>
\end{itemize}
]], { d(1, get_visual) }),
    { condition = line_begin }
  ),

  -- case: cases environment
  s({ trig = "case", name = "cases", dscr = "Cases", wordTrig = false },
    fmta([[
\begin{cases}
	<>
\end{cases}
]], { d(1, get_visual) }),
    { condition = line_begin }
  ),

  -- lorem: lorem ipsum
  s({ trig = "lorem", name = "lorem", dscr = "Lorem ipsum" },
    fmta([=[\lipsum[<>]]=], { i(1, "1-4") })
  ),

  -- eqn: equation environment
  s({ trig = "eqn", name = "equation", dscr = "Equation" },
    fmta([[
\begin{equation}
	<>
\end{equation}
<>
]], { d(1, get_visual), i(0) }),
    { condition = line_begin }
  ),

  -- eqnn: equation* (no number)
  s({ trig = "eqnn", name = "equation*", dscr = "Equation without number" },
    fmta([[
\begin{equation*}
	<>
\end{equation*}
<>
]], { d(1, get_visual), i(0) }),
    { condition = line_begin }
  ),

  -- gat*: gather*
  s({ trig = "gat*", name = "gather*", dscr = "Gather without number" },
    fmta([[
\begin{gather*}
<>
\end{gather*}
<>
]], { d(1, get_visual), i(0) }),
    { condition = line_begin }
  ),

  -- gat: gather
  s({ trig = "gat", name = "gather", dscr = "Gather" },
    fmta([[
\begin{gather}
<>
\end{gather}
<>
]], { d(1, get_visual), i(0) }),
    { condition = line_begin }
  ),

  -- al: align environment
  s({ trig = "al", name = "align", dscr = "Align" },
    fmta([[
\begin{align}
	<>
\end{align}
]], { d(1, get_visual) }),
    { condition = line_begin }
  ),

  -- al*: align* (no number)
  s({ trig = "al*", name = "align*", dscr = "Align without number" },
    fmta([[
\begin{align*}
	<>
\end{align*}
]], { d(1, get_visual) }),
    { condition = line_begin }
  ),

  -- eqa: eqnarray
  s({ trig = "eqa", name = "eqnarray", dscr = "Equation array" },
    fmta([[
\begin{eqnarray}
	<> & <> & <>
\end{eqnarray}
]], { i(1), i(2), i(0) }),
    { condition = line_begin }
  ),

  -- eqann: eqnarray* (no number)
  s({ trig = "eqann", name = "eqnarray*", dscr = "Equation array without number" },
    fmta([[
\begin{eqnarray*}
	<> & <> & <>
\end{eqnarray*}
]], { i(1), i(2), i(0) }),
    { condition = line_begin }
  ),

  -- vrb: verbatim
  s({ trig = "vrb", name = "verbatim", dscr = "Verbatim" },
    fmta([[
\begin{verbatim}
<>
\end{verbatim}
<>
]], { i(1, "verbatim"), i(0) })
  ),
}

M.autosnippets = {
  -- →: item (auto-expand)
  s({ trig = "→", name = "item", dscr = "List item auto", wordTrig = false },
    t("\\item")
  ),
}

return M.snippets, M.autosnippets
