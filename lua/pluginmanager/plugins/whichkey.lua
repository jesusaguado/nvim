return {
    {
        "folke/which-key.nvim",
        event = "VeryLazy",
        opts = {},
        config = function(_, opts)
            local wk = require("which-key")
            wk.setup(opts)
            wk.add({
                { "<leader>d", group = "Debug" },
                { "<leader>o", group = "Organize" },
                { "<leader>g", group = "Git / Go" },
                { "<leader>h", group = "Git hunks" },
                { "<leader>gs", group = "Go: staticcheck" },
                { "<leader>f", group = "Format / Find" },
                { "<leader>j", group = "JS / npm" },
            })
        end,
    }
}
