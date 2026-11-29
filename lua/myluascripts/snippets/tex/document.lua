-- LuaSnip snippets for TeX document structure
-- Migrated from UltiSnips: tex/document.snippets
-- TEX-004: 22 snippets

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

-- Helper: conditional bracket for usepackage
local function conditional_bracket(args, text)
  if args[1][1] and args[1][1] ~= "" then
    return text
  else
    return ""
  end
end

local M = {}

M.snippets = {
  -------------------
  -- PREAMBLE
  -------------------

  -- pac: usepackage with conditional brackets
  s({ trig = "pac", name = "usepackage", dscr = "usepackage - removes square braces if options removed" },
    {
      t("\\usepackage"),
      f(function(args) return conditional_bracket(args, "[") end, { 1 }),
      i(1, "options"),
      f(function(args) return conditional_bracket(args, "]") end, { 1 }),
      t("{"),
      i(2, "package"),
      t("}"),
      i(0),
    },
    { condition = line_begin }
  ),

  -- tmplt: basic article template
  s({ trig = "tmplt", name = "Template", dscr = "Basic article template" },
    fmta([[
\documentclass{article}

\usepackage{import}
\usepackage{pdfpages}
\usepackage{transparent}
\usepackage{xcolor}
<>

\newcommand{\incfig}[2][1]{%
		\def\svgwidth{#1\columnwidth}
		\import{./figures/}{#2.pdf_tex}
}
<>
\pdfsuppresswarningpagegroup=1

\begin{document}
		<>
\end{document}
]], { i(1), i(2), i(0) })
  ),

  -- article: article template with preamble
  s({ trig = "article", name = "article", dscr = "Article template", wordTrig = false },
    fmta([[
\documentclass[10pt,a4paper]{article}
\input{preamble.tex}
\author{<>}
\title{<>}
\begin{document}
\maketitle
<>
\end{document}
]], { i(1), i(2), i(0) })
  ),

  -- light: lightweight article template
  s({ trig = "light", name = "light", dscr = "Lightweight article template" },
    fmta([[
\documentclass[10pt,a4paper]{article}
\input{/home/jesus/docs/lib/Z-bibliographies/light.tex}
\author{<>}
\title{<>}
\begin{document}
\maketitle
<>
\end{document}
]], { i(1), i(2), i(0) })
  ),

  -- input: input file
  s({ trig = "input", name = "input", dscr = "Input file" },
    fmta([[
\input{<>}
<>
]], { i(1, "/PATH/TO/FILE"), i(0) })
  ),

  -- date: insert current date
  s({ trig = "date", name = "date", dscr = "Insert current date", wordTrig = false },
    f(function() return os.date("%Y-%m-%d") end)
  ),

  -- bib: bibliography
  s({ trig = "bib", name = "bib", dscr = "Insert bibliography" },
    fmta([[
\bibliography{/home/jesus/docs/lib/Z-bibliographies/phd.bib}
\bibliographystyle{apadoc}
]], {})
  ),

  -- toc: table of contents
  s({ trig = "toc", name = "toc", dscr = "Table of contents", wordTrig = false },
    t("\\tableofcontents")
  ),

  -------------------
  -- SECTIONS
  -------------------

  -- cha: chapter
  s({ trig = "cha", name = "chapter", dscr = "Chapter", wordTrig = false },
    fmta([[
\chapter{<>}
<>
]], { d(1, get_visual), i(0) })
  ),

  -- sec: section
  s({ trig = "sec", name = "section", dscr = "Section", wordTrig = false },
    fmta([[
\section{<>}
<>
]], { d(1, get_visual), i(0) })
  ),

  -- sec*: section without number
  s({ trig = "sec*", name = "section*", dscr = "Section without number", wordTrig = false },
    fmta([[
\section*{<>}
<>
]], { d(1, get_visual), i(0) })
  ),

  -- subsec: subsection
  s({ trig = "subsec", name = "subsection", dscr = "Subsection", wordTrig = false },
    fmta([[
\subsection{<>}
<>
]], { d(1, get_visual), i(0) })
  ),

  -- sub*: subsection without number
  s({ trig = "sub*", name = "subsection*", dscr = "Subsection without number", wordTrig = false },
    fmta([[
\subsection*{<>}
<>
]], { d(1, get_visual), i(0) })
  ),

  -- subsub: subsubsection
  s({ trig = "subsub", name = "subsubsection", dscr = "Subsubsection", wordTrig = false },
    fmta([[
\subsubsection{<>}
<>
]], { d(1, get_visual), i(0) })
  ),

  -- subsub*: subsubsection without number
  s({ trig = "subsub*", name = "subsubsection*", dscr = "Subsubsection without number", wordTrig = false },
    fmta([[
\subsubsection*{<>}
<>
]], { d(1, get_visual), i(0) })
  ),

  -------------------
  -- REFERENCES
  -------------------

  -- ref: reference
  s({ trig = "ref", name = "ref", dscr = "Reference", wordTrig = false },
    fmta([[\ref{<>}<>]], { i(1), i(0) })
  ),

  -- eref: equation reference
  s({ trig = "eref", name = "eqref", dscr = "Equation reference", wordTrig = false },
    fmta([[\eqref{eqn:<>}<>]], { i(1), i(0) })
  ),

  -- cite: citation
  s({ trig = "cite", name = "cite", dscr = "Citation" },
    fmta([[\cite{<>}<>]], { d(1, get_visual), i(0) })
  ),

  -- label: label
  s({ trig = "label", name = "label", dscr = "Label" },
    fmta([[\label{<>:<>}<>]], { d(1, get_visual), d(2, get_visual), i(0) })
  ),

  -- href: hyperlink reference
  s({ trig = "href", name = "href", dscr = "URL reference" },
    fmta([[\href{<>}{<>}<>]], { i(1, "url"), i(2, "link text"), i(0) })
  ),

  -- %: comment line (80 chars)
  s({ trig = "%", name = "comment", dscr = "Comment line" },
    t("%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%%")
  ),
}

M.autosnippets = {
  -- docls: documentclass (auto-expand)
  s({ trig = "docls", name = "documentclass", dscr = "Document class" },
    fmta([[\documentclass{<>}<>]], { i(1), i(0) }),
    { condition = line_begin }
  ),
}

return M.snippets, M.autosnippets
