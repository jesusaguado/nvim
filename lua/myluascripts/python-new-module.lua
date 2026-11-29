-- Create new Python module (works from buffer or netrw)
vim.api.nvim_create_user_command("PyNewModule", function()
  local cwd

  if vim.bo.filetype == "oil" then
    cwd = require("oil").get_current_dir()
  elseif vim.bo.filetype == "netrw" then
    cwd = vim.fn.expand("%:p:h")
  else
    cwd = vim.fn.expand("%:p:h")
    if cwd == "" then cwd = vim.loop.cwd() end
  end

  -- Ask for module name
  vim.ui.input({ prompt = "New module name: " }, function(module_name)
    if not module_name or module_name == "" then return end

    local module_path = cwd .. "/" .. module_name
    vim.fn.mkdir(module_path, "p")        -- create folder
    local init_file = module_path .. "/__init__.py"
    if vim.fn.filereadable(init_file) == 0 then
      vim.fn.writefile({}, init_file)     -- empty __init__.py
    end

    --vim.cmd("edit " .. init_file)         -- open __init__.py
  end)
end, { nargs = 0 })

-- Keybinding (works everywhere)
vim.keymap.set("n", "<leader>nm", ":PyNewModule<CR>", { desc = "Create Python module in current folder" })
