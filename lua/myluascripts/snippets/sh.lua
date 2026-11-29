-- LuaSnip snippets for Shell/Bash
-- Migrated from UltiSnips: sh.snippets
-- SH-001: 13 snippets
-- Note: Original had priority -50 and Python code for shell detection (simplified to bash)

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local c = ls.choice_node
local d = ls.dynamic_node
local line_begin = require("luasnip.extras.conditions.expand").line_begin

-- Helper: get visual selection
local get_visual = function(args, parent, _, default)
  if #parent.snippet.env.LS_SELECT_RAW > 0 then
    return sn(nil, i(1, parent.snippet.env.LS_SELECT_RAW))
  else
    return sn(nil, i(1, default or ""))
  end
end

local M = {}

M.snippets = {
  -- #!: Shebang (defaults to bash)
  s({ trig = "#!", name = "shebang", dscr = "#!/usr/bin/env bash", priority = 50 },
    {
      t({ "#!/usr/bin/env " }),
      c(1, {
        t("bash"),
        t("sh"),
        t("zsh"),
      }),
      t({ "", "" }),
      i(0),
    },
    { condition = line_begin }
  ),

  -- sbash: Safe bash options
  s({ trig = "sbash", name = "safe bash", dscr = "Safe bash script header with strict options", priority = 50 },
    {
      t({
        "#!/usr/bin/env bash",
        "set -euo pipefail",
        "IFS=$'\\n\\t'",
        "",
        "",
      }),
      i(0),
    },
    { condition = line_begin }
  ),

  -- temp: Tempfile with optional traps
  s({ trig = "temp", name = "tempfile", dscr = "Create tempfile with cleanup trap", priority = 50 },
    {
      i(1, "TMPFILE"), t('="$(mktemp'),
      c(2, {
        sn(nil, { t(" -t "), i(1, "script"), t(".XXXXXX") }),
        t(""),
      }),
      t(')"'),
      t({ "", "" }),
      c(3, {
        sn(nil, {
          t('trap "rm -f \\"$'),
          f(function(args) return args[1][1] end, { 1 }),
          t({ '\\"" EXIT', "" }),
        }),
        t(""),
      }),
      i(0),
    },
    { condition = line_begin }
  ),

  -- case/switch: Case statement (regex trigger)
  s({ trig = "case", name = "case", dscr = "case ... esac", priority = 50 },
    {
      t("case "), i(1, "word"), t({ " in", "\t" }),
      i(2, "pattern"), t({ " )", "\t\t" }),
      d(3, get_visual, {}),
      t({ ";;", "esac" }),
    },
    { condition = line_begin }
  ),

  s({ trig = "sw(itch)?", name = "switch", dscr = "case ... esac", regTrig = true, hidden = true, priority = 50 },
    {
      t("case "), i(1, "word"), t({ " in", "\t" }),
      i(2, "pattern"), t({ " )", "\t\t" }),
      d(3, get_visual, {}),
      t({ ";;", "esac" }),
    },
    { condition = line_begin }
  ),

  -- elif: Elif clause
  s({ trig = "elif", name = "elif", dscr = "elif ... then", priority = 50 },
    {
      t("elif [[ "), i(1, "condition"), t({ " ]]; then", "\t" }),
      d(2, get_visual, {}),
    },
    { condition = line_begin }
  ),

  -- for: C-style for loop
  s({ trig = "for", name = "for loop", dscr = "C-style for loop", priority = 50 },
    {
      t("for (( i = 0; i < "), i(1, "10"), t({ "; i++ )); do", "\t" }),
      d(2, get_visual, {}),
      t({ "", "done" }),
    },
    { condition = line_begin }
  ),

  -- forin: For-in loop
  s({ trig = "forin", name = "for-in loop", dscr = "for ... in ... loop", priority = 50 },
    {
      t("for "), i(1, "item"), t(" in "), i(2, "items"), t({ "; do", "\t" }),
      d(3, get_visual, {}),
      t({ "", "done" }),
    },
    { condition = line_begin }
  ),

  -- here: Here document
  s({ trig = "here", name = "heredoc", dscr = "Here document", priority = 50 },
    {
      t("<<-"), c(1, { t("'EOF'"), t("EOF") }),
      t({ "", "\t" }), i(2),
      t({ "", "" }),
      f(function(args)
        local token = args[1][1] or "EOF"
        return token:gsub("^['\"`]", ""):gsub("['\"`]$", "")
      end, { 1 }),
    }
  ),

  -- iftest: If with test (regex trigger)
  s({ trig = "ift(est)?", name = "if test", dscr = "if [ ... ]", regTrig = true, hidden = true, priority = 50 },
    {
      t("if [ "), i(1, "condition"), t({ " ]; then", "\t" }),
      d(2, get_visual, {}),
      t({ "", "fi" }),
    },
    { condition = line_begin }
  ),

  -- if: If with double brackets
  s({ trig = "if", name = "if", dscr = "if [[ ... ]]", priority = 50 },
    {
      t("if [[ "), i(1, "condition"), t({ " ]]; then", "\t" }),
      d(2, get_visual, {}),
      t({ "", "fi" }),
    },
    { condition = line_begin }
  ),

  -- until: Until loop
  s({ trig = "until", name = "until", dscr = "until ... done", priority = 50 },
    {
      t("until [[ "), i(1, "condition"), t({ " ]]; do", "\t" }),
      d(2, get_visual, {}),
      t({ "", "done" }),
    },
    { condition = line_begin }
  ),

  -- while: While loop (regex trigger)
  s({ trig = "wh(ile)?", name = "while", dscr = "while ... done", regTrig = true, priority = 50 },
    {
      t("while [[ "), i(1, "condition"), t({ " ]]; do", "\t" }),
      d(2, get_visual, {}),
      t({ "", "done" }),
    },
    { condition = line_begin }
  ),

  -- func: Function definition
  s({ trig = "func", name = "function", dscr = "function definition", priority = 50 },
    {
      i(1, "function_name"), t({ " () {", "\t" }),
      d(2, get_visual, {}),
      t({ "", "}" }),
    },
    { condition = line_begin }
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
