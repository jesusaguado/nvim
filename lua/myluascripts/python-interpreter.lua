local M = {}

function M.get_python_path()
  local cwd = vim.fn.getcwd()

  local venv = cwd .. "/.venv/bin/python"
  if vim.fn.executable(venv) == 1 then
    return venv
  end

  local python3 = vim.fn.exepath("python3")
  if python3 ~= "" then
    return python3
  end

  return vim.fn.exepath("python")
end

return M
