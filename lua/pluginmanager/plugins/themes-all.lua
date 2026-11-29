-- lua/plugins/colorschemes.lua
return {
  -- 1️⃣ Catppuccin (mocha)
  {
    "catppuccin/nvim",
    name = "catppuccin",
    lazy = false,
    priority = 1000,
    config = function()
      require("catppuccin").setup({
        flavour = "mocha",  -- ultra-dark variant
        integrations = {
          harpoon = true,
          treesitter = true,
          lsp = true,
        },
      })
    end,
  },

  -- 2️⃣ Kanagawa
  {
    "rebelot/kanagawa.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("kanagawa").setup({
        compile = true,
        undercurl = true,
        commentStyle = { italic = true },
        keywordStyle = { italic = false },
        statementStyle = { bold = true },
        theme = "wave",  -- dark variant
      })
    end,
  },

  -- 3️⃣ Nightfox
  {
    "EdenEast/nightfox.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("nightfox").setup({
        options = {
          transparent = false,
          styles = { comments = "italic", keywords = "bold" },
        },
      })
    end,
  },

  -- 4️⃣ Tokyodark
  {
    "tiagovla/tokyodark.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      require("tokyodark").setup({
        style = "storm",  -- darker variant
      })
    end,
  }
}
