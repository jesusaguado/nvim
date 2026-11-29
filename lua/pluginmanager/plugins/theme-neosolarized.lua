return {
  {
    "svrana/neosolarized.nvim",
    lazy = false,
    priority = 1000,
    dependencies = { "tjdevries/colorbuddy.nvim" },
    config = function()
      require("neosolarized").setup({
        comment_italics = true,       -- italicize comments
        background_set = true,        -- set terminal background
        disable_italics = false,
        high_visibility = false,
        invert = {
          signs = false,
          tablines = false,
          treeflags = false,
          foldmarks = false,
        },
        groups = {
          -- optional: tweak highlight groups
        },
      })
      vim.cmd("colorscheme neosolarized")
    end,
  },
}
