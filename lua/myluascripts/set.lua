-- Line numbering
vim.o.number = true
vim.o.relativenumber = true

-- Highlight the line where the cursor is on
vim.o.cursorline = true

-- Always show the sign column (bookmarks, git, diagnostics) so text never shifts
vim.o.signcolumn = "yes"

-- Minimal number of screen lines to keep above and below the cursor.
vim.o.scrolloff = 10

-- TODO: maybe override with LSP-powered indentation
vim.o.smartindent = true
-- Set the tab width
vim.o.tabstop = 4
-- Set indentation width
vim.o.shiftwidth = 4
-- Convert tabs to spaces
vim.o.expandtab = true
-- Disable line wrapping
vim.o.wrap = false
-- Subtle column guide at 80 chars
vim.o.colorcolumn = "80"
--
-- if performing an operation that would fail due to unsaved changes in the buffer (like `:q`),
-- instead raise a dialog asking if you wish to save the current file(s) See `:help 'confirm'`
vim.o.confirm = true

-- Per-project config: source `.nvim.lua` from the cwd at startup. Untrusted files trigger a
-- :trust prompt (vim.secure). Used e.g. for `vim.g.prettier_on_save = true`.
vim.o.exrc = true

-- Enable list mode
vim.o.list = true
-- apparently this cannot work as of 2026-01-20 with vim.o yet
vim.opt.listchars = {
    tab = "▸ ",      -- Tab as a rightward triangle followed by a space
    lead = "·",        -- Leading spaces (indentation) as a filled arrow (▶)
    trail = "✗",       -- Trailing spaces as a cross mark (✗)
    nbsp = "␣",        -- Non-breaking space as a special symbol (␣)
    precedes = "←",  -- Left arrow for overflow (preceding)
    extends = "→",   -- Right arrow for overflow (extending)
--eol = "⏎",        -- End of line as a line-break symbol (⏎)
--trail = "¶",       -- Trailing spaces as a cross mark (✗)
--space = "·",
}

-- VIMWIKI plugin required
-- Disable compatibility with vi (nocompatible)
vim.o.compatible = false
-- Enable filetype plugin detection
vim.cmd('filetype plugin on')
-- Enable syntax highlighting
vim.cmd('syntax on')



