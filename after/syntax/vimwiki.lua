-- syntax keywords
vim.cmd [[
  syn keyword VimwikiBlock   BLOCK
  syn keyword VimwikiBlock   BLOCK:
  syn keyword VimWikiLater   LATER
  syn keyword VimWikiLater   LATER:
  syn keyword VimWikiDone    DONE
  syn keyword VimWikiDone    DONE:
  syn keyword VimWikiSoso    SOSO
  syn keyword VimWikiSoso    SOSO:
  syn keyword VimWikiInfo    INFO
  syn keyword VimWikiInfo    INFO:
  syn keyword VimWikiNote    NOTE
  syn keyword VimWikiNote    NOTE:
  syn keyword VimWikiIf      IF
  syn keyword VimWikiElse    ELSE
  syn keyword VimWikiDead    DEAD
  syn keyword VimWikiDead    DEAD:
  syn keyword VimWikiFire    FIRE
  syn keyword VimWikiFire    FIRE:
  syn keyword VimWikiDanger  DANGER
  syn keyword VimWikiDanger  DANGER:
  syn keyword VimWikiFireOff FIREOFF
  syn keyword VimWikiFireOff FIREOFF:
  syn keyword VimwikiBlock   QUESTION
  syn keyword VimwikiBlock   QUESTION:
]]


local hl = vim.api.nvim_set_hl

-- strong but not blinding
hl(0, "VimwikiBlock",   { fg = "#1e1e1e", bg = "#d19a66", bold = true })
hl(0, "VimWikiFire",    { fg = "#1e1e1e", bg = "#e06c75", bold = true })
hl(0, "VimWikiDanger",    { fg = "#1e1e1e", bg = "#e06c75", bold = true })
hl(0, "VimWikiFireOff", { fg = "#abb2bf", bg = "#3e4451" })

-- status-like tags
hl(0, "VimWikiDone",  { fg = "#98c379", bold = true })
hl(0, "VimWikiLater", { fg = "#61afef" })
hl(0, "VimWikiSoso",  { fg = "#e5c07b" })
hl(0, "VimWikiDead",  { fg = "#5c6370", italic = true })

-- logic / metadata
hl(0, "VimWikiInfo", { fg = "#c678dd" })
hl(0, "VimWikiNote", { fg = "#c678dd" })
hl(0, "VimWikiIf",   { fg = "#56b6c2", bold = true })
hl(0, "VimWikiElse", { fg = "#56b6c2", bold = true })
