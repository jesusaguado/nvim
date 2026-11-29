-- Find venv python executable (walks up from current file)
local function find_venv()
    local path = vim.fn.expand("%:p:h")
    while path ~= "/" do
        local venv_path = path .. "/.venv/bin/python"
        if vim.fn.executable(venv_path) == 1 then
            return venv_path
        end
        path = vim.fn.fnamemodify(path, ":h")
    end
    return vim.fn.exepath("python3")
end

return {
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "rcarriga/nvim-dap-ui",
            "nvim-neotest/nvim-nio",
            "mfussenegger/nvim-dap-python",
        },
        keys = {
            { "<leader>db", desc = "Toggle breakpoint" },
            { "<leader>dB", desc = "Conditional breakpoint" },
            { "<leader>dc", desc = "Continue" },
            { "<leader>do", desc = "Step over" },
            { "<leader>di", desc = "Step into" },
            { "<leader>dO", desc = "Step out" },
            { "<leader>dr", desc = "Open REPL" },
            { "<leader>dl", desc = "Run last" },
            { "<leader>du", desc = "Toggle UI" },
            { "<leader>dt", desc = "Debug test method" },
            { "<leader>dT", desc = "Debug test class" },
            { "<leader>ds", desc = "Debug selection", mode = "v" },
        },
        config = function()
            local dap = require("dap")
            local dapui = require("dapui")
            local dap_python = require("dap-python")

            -- Setup dap-ui
            dapui.setup()

            -- Auto open/close UI on debug events
            dap.listeners.before.attach.dapui_config = function() dapui.open() end
            dap.listeners.before.launch.dapui_config = function() dapui.open() end
            dap.listeners.before.event_terminated.dapui_config = function() dapui.close() end
            dap.listeners.before.event_exited.dapui_config = function() dapui.close() end

            -- Python debugger setup
            -- Uses debugpy; install via: sudo pacman -S python-debugpy
            dap_python.setup(find_venv())

            -- Keybindings
            vim.keymap.set("n", "<leader>db", dap.toggle_breakpoint, { desc = "Toggle breakpoint" })
            vim.keymap.set("n", "<leader>dB", function()
                dap.set_breakpoint(vim.fn.input("Condition: "))
            end, { desc = "Conditional breakpoint" })
            vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Continue" })
            vim.keymap.set("n", "<leader>do", dap.step_over, { desc = "Step over" })
            vim.keymap.set("n", "<leader>di", dap.step_into, { desc = "Step into" })
            vim.keymap.set("n", "<leader>dO", dap.step_out, { desc = "Step out" })
            vim.keymap.set("n", "<leader>dr", dap.repl.open, { desc = "Open REPL" })
            vim.keymap.set("n", "<leader>dl", dap.run_last, { desc = "Run last" })
            vim.keymap.set("n", "<leader>du", dapui.toggle, { desc = "Toggle UI" })

            -- Python-specific keybindings
            vim.keymap.set("n", "<leader>dt", dap_python.test_method, { desc = "Debug test method" })
            vim.keymap.set("n", "<leader>dT", dap_python.test_class, { desc = "Debug test class" })
            vim.keymap.set("v", "<leader>ds", dap_python.debug_selection, { desc = "Debug selection" })

            -- Go debugger: requires delve
            --   go install github.com/go-delve/delve/cmd/dlv@latest
            dap.adapters.go = {
                type = "server",
                port = "${port}",
                executable = {
                    command = "dlv",
                    args    = { "dap", "-l", "127.0.0.1:${port}" },
                },
            }

            dap.configurations.go = {
                { type = "go", name = "Debug current file", request = "launch", program = "${file}" },
                { type = "go", name = "Debug package",      request = "launch", program = "${fileDirname}" },
                { type = "go", name = "Debug test",         request = "launch", mode = "test", program = "${fileDirname}" },
            }
        end,
    },
}
