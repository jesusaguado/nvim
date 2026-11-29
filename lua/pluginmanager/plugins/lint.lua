return {
    {
        "mfussenegger/nvim-lint",
        ft = { "go" },
        config = function()
            local lint = require("lint")

            -- SA is already covered by gopls staticcheck=true; add the other 3 families here
            local sc = lint.linters.staticcheck
            sc.args = { "-checks=S*,ST*,QF*", "-f", "json" }

            -- The upstream parser passes end_lnum/end_col straight from JSON; some checks
            -- emit end.line=0 which produces -1 after the -1 offset, crashing neovim's
            -- diagnostic API. Clamp to the start position when that happens.
            local orig_parser = sc.parser
            sc.parser = function(output, bufnr, linter_cwd)
                local diags = orig_parser(output, bufnr, linter_cwd)
                for _, d in ipairs(diags) do
                    if d.end_lnum == nil or d.end_lnum < 0 then
                        d.end_lnum = d.lnum
                    end
                    if d.end_col == nil or d.end_col < 0 then
                        d.end_col = d.col
                    end
                end
                return diags
            end

            lint.linters_by_ft = {
                go = { "staticcheck" },
            }

            vim.api.nvim_create_autocmd("BufWritePost", {
                callback = function()
                    if vim.bo.filetype == "go" then
                        lint.try_lint()
                    end
                end,
            })
        end,
    },
}
