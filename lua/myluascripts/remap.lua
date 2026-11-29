-- lua/myluascripts/remap.lua
vim.g.mapleader = " "
-- vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "Project view Netrw" }) -- "pv" stands (probably) for Project View
vim.keymap.set("n", "<leader>pv", vim.cmd.Ex, { desc = "Project view Netrw" }) -- "pv" stands (probably) for Project View
-- Oil.Nvim key maps
vim.keymap.set("n", "-", "<CMD>Oil<CR>", { desc = "Open parent directory" })
-- Use <Esc> to exit terminal mode
vim.keymap.set('t', '<Esc>', '<C-\\><C-n>')

-- for scratch running
vim.keymap.set("n", "<leader>ps", require("myluascripts.python-scratch-running").open_scratch, { desc = "Open Python scratch.py" })

-- run current Python file
vim.keymap.set(
	"n",
	"<leader>pr",
	function()
		require("myluascripts.python-run-current").run_current()
	end,
	{ desc = "Run current Python file" }
)

-- close the floating terminal
vim.keymap.set(
	"n",
	"<leader>pc",
	function()
		require("myluascripts.python-run-current").close_terminal()
	end,
	{ desc = "Close Python terminal" }
)

-- git add the current file
vim.keymap.set("n", "<leader>ga", "<cmd>GitAddCurrentFile<CR>", { desc = "Git add current file" })

-- delete all trailing whitespaces in the current buffer
vim.keymap.set(
    "n",
    "<leader>tw",
    ":%s/\\s\\+$//e<CR>",
    { desc = "Trim trailing whitespace" }
)

-- comment toggle alias (mirrors IDE <leader>/)
vim.keymap.set("n", "<leader>/", "gcc", { desc = "Toggle comment", remap = true })
vim.keymap.set("v", "<leader>/", "gc", { desc = "Toggle comment", remap = true })

vim.keymap.set({ "n", "v" }, "<leader>fm", function()
    require("myluascripts.format").format({ async = true })
end, { desc = "Format file/selection (LSP or project prettier)" })

vim.keymap.set("n", "<leader>ft", function()
    vim.g.format_on_save = not vim.g.format_on_save
    vim.notify("Format on save: " .. (vim.g.format_on_save and "ON" or "OFF"))
end, { desc = "Toggle format on save" })

vim.keymap.set("n", "<leader>fp", function()
    vim.g.prettier_on_save = not vim.g.prettier_on_save
    vim.notify("Prettier on save: " .. (vim.g.prettier_on_save and "ON" or "OFF"))
end, { desc = "Toggle prettier on save (TS/JS/CSS/JSON)" })

vim.keymap.set("n", "<leader>pt", "<cmd>VimwikiTagToggle PRIVATE<CR>")
vim.keymap.set("n", "<leader>pd", "<cmd>VimwikiTagToggle PENDING<CR>")

-- Map <A-j>, <A-k>, <A-h>, <A-l> to navigate between windows in any modes
-- TODO conflicts with own settings for st terminal scrolling
-- vim.keymap.set({ 't', 'i' }, '<A-h>', '<C-\\><C-n><C-w>h')
-- vim.keymap.set({ 't', 'i' }, '<A-j>', '<C-\\><C-n><C-w>j')
-- vim.keymap.set({ 't', 'i' }, '<A-k>', '<C-\\><C-n><C-w>k')
-- vim.keymap.set({ 't', 'i' }, '<A-l>', '<C-\\><C-n><C-w>l')
-- vim.keymap.set({ 'n' }, '<A-h>', '<C-w>h')
-- vim.keymap.set({ 'n' }, '<A-j>', '<C-w>j')
-- vim.keymap.set({ 'n' }, '<A-k>', '<C-w>k')
-- vim.keymap.set({ 'n' }, '<A-l>', '<C-w>l')
