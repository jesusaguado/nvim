-- LuaSnip snippets for TeX tables
-- Migrated from UltiSnips: tex/tables.snippets
-- TEX-007: 4 snippets

local ls = require("luasnip")
local s = ls.snippet
local sn = ls.snippet_node
local t = ls.text_node
local i = ls.insert_node
local f = ls.function_node
local d = ls.dynamic_node
local fmta = require("luasnip.extras.fmt").fmta

-- Helper: convert 't' to 'tabular', 'a' to 'array', else keep as-is
local function tabular_or_array(args)
  local input = args[1][1]
  if input == "t" then
    return "tabular"
  elseif input == "a" then
    return "array"
  else
    return input
  end
end

-- Helper: generate column separators from column spec (e.g., "ccc" -> " &  & ")
local function generate_separators(args)
  local spec = args[1][1]
  local count = 0
  for _ in spec:gmatch("[clr]") do
    count = count + 1
  end
  if count <= 1 then
    return ""
  end
  local seps = {}
  for j = 1, count - 1 do
    seps[j] = " & "
  end
  return table.concat(seps)
end

-- Helper: generate table rows for gentbl snippet
local function generate_table(rows, cols)
  local lines = {}
  for r = 1, rows do
    local cells = {}
    for c = 1, cols do
      cells[c] = " "
    end
    local line = table.concat(cells, " & ")
    if r < rows then
      line = line .. " \\\\"
    end
    lines[r] = "\t" .. line
  end
  return table.concat(lines, "\n")
end

-- Helper: generate a single table row for tr snippet
local function generate_row(cols)
  local cells = {}
  for c = 1, cols do
    cells[c] = " "
  end
  return table.concat(cells, " & ") .. " \\\\"
end

local M = {}

M.snippets = {
  -- tabular / array environment
  s({ trig = "tab", name = "tabular", dscr = "tabular / array environment", snippetType = "snippet" },
    {
      t("\\begin{"), i(1, "t"), f(tabular_or_array, { 1 }), t("}{"), i(2, "c"), t({ "}", "\t" }),
      i(0), f(generate_separators, { 2 }),
      t({ "", "\\end{" }), d(3, function(args) return sn(nil, { t(tabular_or_array({ args[1] })) }) end, { 1 }), t("}")
    }
  ),

  -- Table environment
  s({ trig = "table", name = "table", dscr = "Table environment", snippetType = "snippet" },
    {
      t({ "\\begin{table}[" }), i(1, "htpb"), t({ "]", "\t\\centering", "\t\\caption{" }), i(2, "caption"),
      t({ "}", "\t\\label{tab:" }), i(3, "label"), t({ "}", "", "\t\\begin{" }),
      i(4, "t"), f(tabular_or_array, { 4 }), t("}{"), i(5, "c"), t({ "}", "\t\t" }),
      i(0), f(generate_separators, { 5 }),
      t({ "", "\t\\end{" }), d(6, function(args) return sn(nil, { t(tabular_or_array({ args[1] })) }) end, { 4 }), t("}"),
      t({ "", "\\end{table}" })
    }
  ),

  -- Generate table of width x height (regex trigger)
  s({ trig = "gentbl(%d+)x(%d+)", name = "gentbl", dscr = "Generate table of width by height", regTrig = true, snippetType = "snippet" },
    d(1, function(args, snip)
      local cols = tonumber(snip.captures[1]) or 2
      local rows = tonumber(snip.captures[2]) or 2
      local col_spec = string.rep("c", cols)
      local body = generate_table(rows, cols)
      return sn(nil, {
        t({ "\\begin{tabular}{" .. col_spec .. "}", "" }),
        t(vim.split(body, "\n", { plain = true })),
        t({ "", "\\end{tabular}" })
      })
    end, {})
  ),

  -- Add table row of dimension (regex trigger)
  s({ trig = "tr(%d+)", name = "tablerow", dscr = "Add table row of dimension", regTrig = true, snippetType = "snippet" },
    d(1, function(args, snip)
      local cols = tonumber(snip.captures[1]) or 2
      return sn(nil, { t(generate_row(cols)) })
    end, {})
  ),
}

M.autosnippets = {}

return M.snippets, M.autosnippets
