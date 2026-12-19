local function find_venv()
    local path = vim.fn.expand("%:p:h") -- current file dir
    local root = vim.loop.cwd() -- fallback root
    while path ~= "/" do
        local venv_path = path .. "/.venv/bin/python"
        if vim.fn.executable(venv_path) == 1 then
            return venv_path
        end
        path = vim.fn.fnamemodify(path, ":h") -- go up one level
    end
    -- fallback to system python
    return vim.fn.exepath("python3")
end

local ts_filetypes = {
    typescript = true,
    typescriptreact = true,
    javascript = true,
    javascriptreact = true,
}

return {
    {
        "neovim/nvim-lspconfig",
        dependencies = {
            {
                "folke/lazydev.nvim",
                ft = "lua",
                opts = {
                    library = {
                        { path = "${3rd}/luv/library", words = { "vim%.uv" } },
                    },
                },
            },
        },
        config = function()
            -- advertise nvim-cmp capabilities to every server
            vim.lsp.config('*', {
                capabilities = require('cmp_nvim_lsp').default_capabilities(),
            })

            -- lua-language-server (lazydev injects vim runtime)
            vim.lsp.config("lua_ls", {})
            vim.lsp.enable("lua_ls")

            -- ===== Python LSP =====
            vim.lsp.config("pyright", {
                before_init = function(_, config)
                    config.settings.python.pythonPath = find_venv()
                end,
                settings = {
                    python = {
                        analysis = {
                            -- scan your workspace for modules
                            autoSearchPaths = true,
                            useLibraryCodeForTypes = true,
                            diagnosticMode = "workspace",
                            -- optionally enable type checking
                            typeCheckingMode = "basic",
                            -- These are critical
                            reportUndefinedVariable = true,
                            reportMissingImports = true,                 },
                        },
                    },
                })
                vim.lsp.enable("pyright")

                -- ===== Ruff LSP (formatting + import organisation) =====
                vim.lsp.config("ruff", {
                    init_options = {
                        settings = {
                            lint = { select = { "E", "F", "I" } },
                        },
                    },
                })
                vim.lsp.enable("ruff")

                -- ===== Go LSP =====
                vim.lsp.config("gopls", {
                    settings = {
                        gopls = {
                            analyses = {
                                unusedparams = true,
                                shadow = true,
                            },
                            staticcheck = true,
                            gofumpt = true,
                            completeUnimported = true,
                            deepCompletion = true,
                        },
                    },
                })
                vim.lsp.enable("gopls")

                -- ===== TypeScript / React LSP =====
                -- defaults (cmd, filetypes, lockfile root) come from nvim-lspconfig
                vim.lsp.config("vtsls", {
                    -- organizeImports actions chain this VS Code telemetry command; vtsls
                    -- doesn't advertise it, so Neovim errors unless the client handles it
                    commands = {
                        ["_typescript.didOrganizeImports"] = function() end,
                    },
                    -- save files whose imports vtsls rewrites after an Oil move
                    handlers = {
                        ["workspace/applyEdit"] = require("myluascripts.oil-ts-imports").apply_edit,
                    },
                    settings = {
                        vtsls = {
                            -- prefer the project's node_modules/typescript over the bundled one
                            autoUseWorkspaceTsdk = true,
                            -- CSS completions/diagnostics inside styled-components templates;
                            -- installed with `npm i -g --prefix ~/.local @styled/typescript-styled-plugin`
                            tsserver = {
                                globalPlugins = {
                                    {
                                        name = "@styled/typescript-styled-plugin",
                                        location = vim.fn.expand("~/.local/lib/node_modules"),
                                        enableForWorkspaceTypeScriptVersions = true,
                                    },
                                },
                            },
                        },
                        typescript = {
                            updateImportsOnFileMove = { enabled = "always" },
                        },
                        javascript = {
                            updateImportsOnFileMove = { enabled = "always" },
                        },
                    },
                })
                vim.lsp.enable("vtsls")

                -- ===== ESLint LSP (diagnostics + fix-all, never formats) =====
                -- uses the project's eslint + config; root_dir only resolves when an
                -- eslint config file exists, so non-JS projects never start it
                vim.lsp.config("eslint", {
                    settings = { format = false },
                })
                vim.lsp.enable("eslint")

                -- ===== Markdown LSP (linting + formatting via rumdl fmt) =====
                vim.lsp.config("rumdl", {
                    cmd = { "rumdl", "server" },
                    filetypes = { "markdown", "vimwiki" },
                    settings = {
                        rumdl = {
                            lineLength = 100,
                        },
                    },
                })
                vim.lsp.enable("rumdl")

                -- keymaps on attach
                vim.api.nvim_create_autocmd("LspAttach", {
                    callback = function(args)
                        local buf = args.buf
                        local opts = { buffer = buf, silent = true, noremap = true }

                        vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, { silent = true, noremap = true })
                        vim.keymap.set("n", "gd", vim.lsp.buf.definition, opts)
                        vim.keymap.set("n", "K", vim.lsp.buf.hover, opts)
                        vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, opts)
                        vim.keymap.set("n", "<leader>tn", vim.lsp.buf.references, opts)
                        vim.keymap.set("n", "<leader>e", vim.diagnostic.open_float, opts)
                        vim.keymap.set("n", "<leader>q", vim.diagnostic.setloclist, opts)
                        vim.keymap.set("i", "<C-s>", vim.lsp.buf.signature_help, opts)  -- signature help in insert mode
                        vim.keymap.set("n", "<C-s>", vim.lsp.buf.signature_help, opts)  -- signature help in normal mode

                        vim.keymap.set("n", "<leader>td", function()
                            for _, win in ipairs(vim.fn.getwininfo()) do
                                if win.loclist == 1 then
                                    vim.cmd("lclose")
                                    return
                                end
                            end
                            vim.diagnostic.setloclist()
                        end, opts)

                        -- organizeImports — Python (ruff) and Go (gopls)
                        if vim.bo[buf].filetype == "python" then
                            vim.keymap.set("n", "<leader>oi", function()
                                vim.lsp.buf.code_action({
                                    context = { only = { "source.organizeImports" }, diagnostics = {} },
                                    apply = true,
                                })
                            end, vim.tbl_extend("force", opts, { desc = "Organize imports (ruff)" }))
                        elseif vim.bo[buf].filetype == "go" then
                            vim.keymap.set("n", "<leader>oi", function()
                                vim.lsp.buf.code_action({
                                    context = { only = { "source.organizeImports" }, diagnostics = {} },
                                    apply = true,
                                })
                            end, vim.tbl_extend("force", opts, { desc = "Organize imports (gopls)" }))
                        elseif ts_filetypes[vim.bo[buf].filetype] then
                            local function ts_action(kind)
                                return function()
                                    vim.lsp.buf.code_action({
                                        context = { only = { kind }, diagnostics = {} },
                                        apply = true,
                                    })
                                end
                            end
                            vim.keymap.set("n", "<leader>oi", ts_action("source.organizeImports"),
                                vim.tbl_extend("force", opts, { desc = "Organize imports (vtsls)" }))
                            vim.keymap.set("n", "<leader>oa", ts_action("source.addMissingImports.ts"),
                                vim.tbl_extend("force", opts, { desc = "Add missing imports (vtsls)" }))
                            vim.keymap.set("n", "<leader>ou", ts_action("source.removeUnused.ts"),
                                vim.tbl_extend("force", opts, { desc = "Remove unused (vtsls)" }))
                        end

                        -- eslint fix-all (manual only, never on save)
                        local client = vim.lsp.get_client_by_id(args.data.client_id)
                        if client and client.name == "eslint" then
                            vim.keymap.set("n", "<leader>of", "<cmd>LspEslintFixAll<cr>",
                                vim.tbl_extend("force", opts, { desc = "Fix all (eslint)" }))
                        end
                    end,
                })
            end,
        },
    }
