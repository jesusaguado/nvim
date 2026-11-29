local script = vim.fn.stdpath("config") .. "/scripts/update_imports.py"

local function oil_url_to_path(url)
    -- oil:///absolute/path  →  /absolute/path
    return url:gsub("^oil://", "")
end

local function is_python(path)
    return path:match("%.py$") ~= nil
end

vim.api.nvim_create_autocmd("User", {
    pattern = "OilActionsPost",
    callback = function(args)
        local root = vim.fn.getcwd()
        local python = vim.fn.exepath("python3")
        if python == "" then
            return
        end

        for _, action in ipairs(args.data.actions) do
            if action.type == "move" then
                local src = oil_url_to_path(action.src_url)
                local dst = oil_url_to_path(action.dest_url)

                if is_python(src) and is_python(dst) then
                    local cmd = { python, script, src, dst, root }
                    vim.system(cmd, { text = true }, function(result)
                        if result.code ~= 0 then
                            vim.schedule(function()
                                vim.notify(
                                    "update_imports failed:\n" .. (result.stderr or ""),
                                    vim.log.levels.ERROR
                                )
                            end)
                            return
                        end

                        -- reload any open buffers that were rewritten
                        local changed = {}
                        for line in (result.stdout or ""):gmatch("[^\n]+") do
                            changed[line] = true
                        end

                        vim.schedule(function()
                            -- tell LSP servers the file was deleted from src and created at dst
                            local file_changes = {
                                { uri = vim.uri_from_fname(src), type = 3 }, -- Deleted
                                { uri = vim.uri_from_fname(dst), type = 1 }, -- Created
                            }
                            for _, client in ipairs(vim.lsp.get_clients()) do
                                client.notify("workspace/didChangeWatchedFiles", {
                                    changes = file_changes,
                                })
                            end

                            -- reload any open buffers that were rewritten
                            for _, buf in ipairs(vim.api.nvim_list_bufs()) do
                                local name = vim.api.nvim_buf_get_name(buf)
                                if changed[name] then
                                    vim.api.nvim_buf_call(buf, function()
                                        vim.cmd("checktime")
                                    end)
                                end
                            end
                            if next(changed) then
                                vim.notify("Imports updated after file move.", vim.log.levels.INFO)
                            end
                        end)
                    end)
                end
            end
        end
    end,
})
