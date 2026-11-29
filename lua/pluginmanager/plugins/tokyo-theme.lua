-- this simply installs the colorscheme plugin without setting it
return { "folke/tokyonight.nvim" }
--[[
-- this would actually also set it. Visit .config/nvim/after/plugin/ to check the colorscheme setting there
return { "folke/tokyonight.nvim", config = function() vim.cmd.colorscheme "tokyonight" end }
]]

