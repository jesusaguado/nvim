return {
  {
    "lewis6991/gitsigns.nvim",
    opts = {
      on_attach = function(bufnr)
        local gs = require("gitsigns")
        local function map(lhs, rhs, desc)
          vim.keymap.set("n", lhs, rhs, { buffer = bufnr, desc = desc })
        end

        -- Like <leader>e for diagnostics: floating diff of the change under cursor
        map("<leader>hp", gs.preview_hunk, "Git: preview hunk (float)")
        map("<leader>hr", gs.reset_hunk, "Git: reset (undo) hunk")
        map("<leader>hb", function() gs.blame_line({ full = true }) end, "Git: blame line")

        -- Jump between changes (falls back to normal ]c/[c in diff mode)
        map("]c", function()
          if vim.wo.diff then vim.cmd.normal({ "]c", bang = true }) else gs.nav_hunk("next") end
        end, "Git: next hunk")
        map("[c", function()
          if vim.wo.diff then vim.cmd.normal({ "[c", bang = true }) else gs.nav_hunk("prev") end
        end, "Git: prev hunk")
      end,
    },
  },
}
