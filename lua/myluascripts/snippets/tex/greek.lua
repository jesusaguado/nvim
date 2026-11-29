-- LuaSnip snippets for TeX greek letters and special symbols
-- Migrated from UltiSnips: tex/greek.snippets
-- TEX-005: 30 snippets

local ls = require("luasnip")
local s = ls.snippet
local t = ls.text_node
local i = ls.insert_node

local M = {}

M.snippets = {
  -- Greek letters (lowercase)
  s({ trig = "alp", name = "alpha", dscr = "alpha", wordTrig = false },
    t("\\alpha")
  ),

  s({ trig = "eps", name = "epsilon", dscr = "epsilon", wordTrig = false },
    t("\\varepsilon")
  ),

  s({ trig = "bet", name = "beta", dscr = "beta", wordTrig = false },
    t("\\beta")
  ),

  s({ trig = "gam", name = "gamma", dscr = "gamma", wordTrig = false },
    t("\\gamma")
  ),

  s({ trig = "lam", name = "lambda", dscr = "lambda", wordTrig = false },
    t("\\lambda")
  ),

  s({ trig = "io", name = "iota", dscr = "iota", wordTrig = false },
    t("\\iota")
  ),

  s({ trig = "om", name = "omega", dscr = "omega", wordTrig = false },
    t("\\omega")
  ),

  s({ trig = "mu", name = "mu", dscr = "mu", wordTrig = false },
    { t("\\mu "), i(0) }
  ),

  s({ trig = "nu", name = "nu", dscr = "nu", wordTrig = false },
    { t("\\nu "), i(0) }
  ),

  s({ trig = "sig", name = "sigma", dscr = "sigma", wordTrig = false },
    t("\\sigma")
  ),

  s({ trig = "tau", name = "tau", dscr = "tau", wordTrig = false },
    t("\\tau")
  ),

  s({ trig = "eta", name = "eta", dscr = "eta", wordTrig = false },
    t("\\eta")
  ),

  s({ trig = "del", name = "delta", dscr = "delta", wordTrig = false },
    t("\\delta")
  ),

  s({ trig = "rh", name = "rho", dscr = "rho", wordTrig = false },
    t("\\rho")
  ),

  s({ trig = "ph", name = "phi", dscr = "phi", wordTrig = false },
    t("\\phi")
  ),

  s({ trig = "vp", name = "varphi", dscr = "varphi" },
    t("\\varphi")
  ),

  s({ trig = "pi", name = "pi", dscr = "pi", wordTrig = false },
    t("\\pi")
  ),

  s({ trig = "ps", name = "psi", dscr = "psi", wordTrig = false },
    t("\\psi")
  ),

  s({ trig = "tht", name = "theta", dscr = "theta", wordTrig = false },
    t("\\theta")
  ),

  -- Greek letters (uppercase)
  s({ trig = "Gam", name = "Gamma", dscr = "Gamma", wordTrig = false },
    t("\\Gamma")
  ),

  s({ trig = "Lam", name = "Lambda", dscr = "Lambda", wordTrig = false },
    t("\\Lambda")
  ),

  s({ trig = "Om", name = "Omega", dscr = "Omega", wordTrig = false },
    t("\\Omega")
  ),

  s({ trig = "Del", name = "Delta", dscr = "Delta", wordTrig = false },
    t("\\Delta")
  ),

  s({ trig = "Sig", name = "Sigma", dscr = "Sigma", wordTrig = false },
    t("\\Sigma")
  ),

  s({ trig = "Ph", name = "Phi", dscr = "Phi", wordTrig = false },
    t("\\Phi")
  ),

  s({ trig = "Ps", name = "Psi", dscr = "Psi", wordTrig = false },
    t("\\Psi")
  ),

  s({ trig = "Tht", name = "Theta", dscr = "Theta", wordTrig = false },
    t("\\Theta")
  ),
}

M.autosnippets = {
  -- Special symbols (keyboard shortcuts)
  s({ trig = "ð", name = "partial", dscr = "partial symbol", wordTrig = false },
    t("\\partial")
  ),

  s({ trig = "Ð", name = "bar partial", dscr = "bar partial symbol", wordTrig = false },
    t("\\bar{\\partial}")
  ),

  s({ trig = "ø", name = "emptyset", dscr = "empty set", wordTrig = false },
    t("\\emptyset")
  ),
}

return M.snippets, M.autosnippets
