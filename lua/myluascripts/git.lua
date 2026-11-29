-- Create a command `:GitAddCurrentFile` that stages the current file
vim.api.nvim_create_user_command('GitAddCurrentFile', function()
    local filename = vim.api.nvim_buf_get_name(0)
    if filename == '' then
        print('No file associated with this buffer')
        return
    end
    local result = vim.fn.system({ 'git', 'add', filename })
    if vim.v.shell_error ~= 0 then
        print('git add failed: ' .. result)
    else
        print('Staged: ' .. vim.fn.fnamemodify(filename, ':~:.'))
    end
end,
{ desc = 'Stage the current file with git add' }
)

-- Create a command `:GitBlameLine` that print the git blame for the current line
vim.api.nvim_create_user_command('GitBlameLine', function()
    local line_number = vim.fn.line('.') -- Get the current line number. See `:h line()`
    local filename = vim.api.nvim_buf_get_name(0)
    print(vim.fn.system({ 'git', 'blame', '-L', line_number .. ',+1', filename }))
end, 
{ desc = 'Print the git blame for the current line' }
)
