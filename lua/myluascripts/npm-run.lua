-- Run package.json scripts in a float (TICK-013).
-- One terminal per (project root, script): pressing the key again while the script is
-- running only hides/shows the float, so long-running ones (`dev`) keep going.
-- Pressing it after the script exited re-runs it.

-- key = root .. ":" .. script -> { buf, win, job, script }
local runs = {}

local function project_root()
    -- inside one of our floats the buffer is a term://, so reuse that run's root
    local cur = vim.api.nvim_get_current_buf()
    for _, run in pairs(runs) do
        if run.buf == cur then
            return run.root
        end
    end
    local root = vim.fs.root(0, "package.json") or vim.fs.root(vim.fn.getcwd(), "package.json")
    if not root then
        vim.notify("npm: no package.json above this file or cwd", vim.log.levels.WARN)
    end
    return root
end

local function read_scripts(root)
    local ok, pkg = pcall(vim.json.decode, table.concat(vim.fn.readfile(root .. "/package.json"), "\n"))
    if not ok or type(pkg.scripts) ~= "table" then
        return {}
    end
    return pkg.scripts
end

local function is_running(run)
    return run.job and vim.fn.jobwait({ run.job }, 0)[1] == -1
end

local function open_win(buf, script)
    local width  = math.floor(vim.o.columns * 0.8)
    local height = math.floor(vim.o.lines   * 0.7)
    return vim.api.nvim_open_win(buf, true, {
        relative  = "editor",
        width     = width,
        height    = height,
        row       = math.floor((vim.o.lines   - height) / 2),
        col       = math.floor((vim.o.columns - width)  / 2),
        style     = "minimal",
        border    = "rounded",
        title     = " npm run " .. script .. " ",
        title_pos = "center",
    })
end

local function start(root, script)
    local key = root .. ":" .. script
    local old = runs[key]
    if old and vim.api.nvim_buf_is_valid(old.buf) then
        if vim.api.nvim_win_is_valid(old.win) then
            vim.api.nvim_win_close(old.win, true)
        end
        vim.api.nvim_buf_delete(old.buf, { force = true })
    end

    local buf = vim.api.nvim_create_buf(false, true) -- scratch => bufhidden=hide, survives hiding
    local run = { buf = buf, script = script, root = root }
    run.win = open_win(buf, script)
    run.job = vim.fn.jobstart({ "npm", "run", script }, {
        term = true,
        cwd = root,
        on_exit = function(_, code)
            vim.schedule(function()
                -- tell about it when the float isn't visible (e.g. a hidden build/lint)
                if not vim.api.nvim_win_is_valid(run.win) then
                    vim.notify(("npm run %s: %s"):format(script, code == 0 and "done" or "failed (" .. code .. ")"),
                        code == 0 and vim.log.levels.INFO or vim.log.levels.ERROR)
                end
            end)
        end,
    })
    vim.keymap.set("n", "q", function()
        vim.api.nvim_win_hide(run.win)
    end, { buffer = buf, desc = "Hide npm float" })
    runs[key] = run
end

local function toggle(script)
    local root = project_root()
    if not root then
        return
    end
    local run = runs[root .. ":" .. script]
    if run and vim.api.nvim_win_is_valid(run.win) then
        vim.api.nvim_win_hide(run.win)
    elseif run and vim.api.nvim_buf_is_valid(run.buf) and is_running(run) then
        run.win = open_win(run.buf, script)
        vim.cmd("normal! G")
    else
        if not read_scripts(root)[script] then
            vim.notify(("npm: no \"%s\" script in %s/package.json"):format(script, root), vim.log.levels.WARN)
            return
        end
        start(root, script)
    end
end

local function pick()
    local root = project_root()
    if not root then
        return
    end
    local scripts = read_scripts(root)
    local names = vim.tbl_keys(scripts)
    table.sort(names)
    vim.ui.select(names, {
        prompt = "npm run",
        format_item = function(name)
            local run = runs[root .. ":" .. name]
            return name .. (run and is_running(run) and " ● " or "   ") .. scripts[name]
        end,
    }, function(choice)
        if choice then
            toggle(choice)
        end
    end)
end

local function stop()
    local running = vim.tbl_filter(is_running, vim.tbl_values(runs))
    if #running == 0 then
        vim.notify("npm: nothing running")
        return
    end
    vim.ui.select(running, {
        prompt = "Stop npm script",
        format_item = function(run) return run.script end,
    }, function(run)
        if run then
            vim.fn.jobstop(run.job)
        end
    end)
end

vim.keymap.set("n", "<leader>jd", function() toggle("dev") end,   { desc = "npm: dev (toggle float)" })
vim.keymap.set("n", "<leader>jb", function() toggle("build") end, { desc = "npm: build" })
vim.keymap.set("n", "<leader>jl", function() toggle("lint") end,  { desc = "npm: lint" })
vim.keymap.set("n", "<leader>jj", pick,                           { desc = "npm: pick script" })
vim.keymap.set("n", "<leader>jk", stop,                           { desc = "npm: stop running script" })
