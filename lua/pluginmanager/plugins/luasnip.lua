return {
    "L3MON4D3/LuaSnip",
    config = function()
        local ls = require("luasnip")
        -- Global LuaSnip config
        ls.config.setup({ enable_autosnippets = true, }) -- Load Lua snippet files from modular folder
        require("luasnip.loaders.from_lua").lazy_load({ paths = vim.fn.expand("~/.config/nvim/lua/myluascripts/snippets") }) end,
    }
