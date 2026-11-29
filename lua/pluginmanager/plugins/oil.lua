return {
  'stevearc/oil.nvim',
  ---@module 'oil'
  ---@type oil.SetupOpts
  opts = {},
  -- Optional dependencies
  -- dependencies = { { "nvim-mini/mini.icons", opts = {} } },
  dependencies = { "nvim-tree/nvim-web-devicons" }, -- use if you prefer nvim-web-devicons
  -- Lazy loading is not recommended because it is very tricky to make it work correctly in all situations.
  lazy = false,
  config = function()
      require("oil").setup({
          default_file_explorer = true,
          lsp_file_methods = {
              autosave_changes = "unmodified",
          },
          view_options = {
              show_hidden = true,
              is_hidden_file = function(name, _)
                  return name == "__pycache__" or vim.startswith(name, ".")
              end,
          },
      })
  end,
}
