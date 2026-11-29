-- https://github.com/nvim-treesitter/nvim-treesitter
return {
    {
        'nvim-treesitter/nvim-treesitter',
        lazy = false,
        build = ':TSUpdate',
        config = function()
            -- main branch: setup only takes install_dir; highlight/indent are enabled per buffer below
            require'nvim-treesitter'.setup {
                -- Directory to install parsers and queries to (prepended to `runtimepath` to have priority)
                install_dir = vim.fn.stdpath('data') .. '/site',
            }
            require'nvim-treesitter'.install {
                "vimdoc", "go", "python", "html", "scala",
                "typescript", "javascript", "tsx", "css", "json", "styled",
            }

            -- keep vim's GetPythonIndent; treesitter python indent has rough edges
            local no_ts_indent = { python = true }

            vim.api.nvim_create_autocmd("FileType", {
                callback = function(args)
                    -- pcall: filetypes without an installed parser keep regex syntax
                    if not pcall(vim.treesitter.start, args.buf) then
                        return
                    end
                    if not no_ts_indent[vim.bo[args.buf].filetype] then
                        vim.bo[args.buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
                    end
                end,
                desc = "Start treesitter highlighting/indent",
            })
        end,
    }
}
