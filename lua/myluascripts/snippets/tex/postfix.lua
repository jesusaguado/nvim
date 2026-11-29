-- LuaSnip snippets for TeX postfix notation
-- Migrated from UltiSnips: tex/postfix.snippets
-- TEX-008: 8 snippets

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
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

-- Helper: replace 'q' with '\psi' and 'f' with '\phi'
local function replace_qf(str)
  return str:gsub("q", "\\psi"):gsub("f", "\\phi")
end

local M = {}

M.snippets = {
  -- bar with visual selection
  s({ trig = "bar", name = "bar", dscr = "Bar accent", wordTrig = true },
    fmta([[\bar{<>}<>]], { d(1, get_visual), i(0) })
  ),

  -- underline with visual selection
  s({ trig = "ubar", name = "underbar", dscr = "Under bar / underline", wordTrig = true },
    fmta([[\underline{<>}<>]], { d(1, get_visual), i(0) })
  ),

  -- bra
  s({ trig = "bra", name = "bra", dscr = "Bra from bracket", wordTrig = false },
    fmta([[\bra{<>}<>]], { i(1), i(0) })
  ),

  -- ket
  s({ trig = "ket", name = "ket", dscr = "Ket from bracket", wordTrig = false },
    fmta([[\ket{<>}<>]], { i(1), i(0) })
  ),

  -- braket
  s({ trig = "braket", name = "braket", dscr = "Braket", wordTrig = false },
    fmta([[\braket{<>}<>]], { i(1), i(0) })
  ),

  -- <..| -> \bra{..} with q->psi, f->phi replacement
  s({ trig = "<(.-)%|", name = "bra auto", dscr = "Bra from angle bracket", regTrig = true, wordTrig = true },
    f(function(args, snip)
      local content = snip.captures[1] or ""
      return "\\bra{" .. replace_qf(content) .. "}"
    end, {})
  ),

  -- |..> -> \ket{..} with q->psi, f->phi replacement
  s({ trig = "|(.-)>", name = "ket auto", dscr = "Ket from angle bracket", regTrig = true, wordTrig = true },
    f(function(args, snip)
      local content = snip.captures[1] or ""
      return "\\ket{" .. replace_qf(content) .. "}"
    end, {})
  ),
}

M.autosnippets = {
  -- \bra{..}..> -> \braket{..}{..} with replacement
  s({ trig = "(.*)\\bra{(.-)}([^|]-)>", name = "braket auto", dscr = "Braket completion", regTrig = true, wordTrig = true },
    f(function(args, snip)
      local prefix = snip.captures[1] or ""
      local bra_content = snip.captures[2] or ""
      local ket_content = snip.captures[3] or ""
      return prefix .. "\\braket{" .. bra_content .. "}{" .. replace_qf(ket_content) .. "}"
    end, {})
  ),
}

return M.snippets, M.autosnippets
