-- prints current date upon pressing F3 in insert mode
vim.keymap.set("i", "<F3>", function()
    return os.date("%Y-%m-%d")
end, { expr = true })
-- prints current time upon pressing F4 in insert mode
vim.keymap.set(
    "i",
    "<F4>",
    function()
        return os.date("%H:%M")
    end,
    { expr = true },
    { desc = "Insert time" }
)
-- prints current datetime ISO upon pressing F5 in inser mode
vim.keymap.set(
    "i",
    "<F5>",
    function()
        local t = os.time()
        local utc = os.time(os.date("!*t", t))
        local offset = os.difftime(t, utc)

        local sign = offset >= 0 and "+" or "-"
        offset = math.abs(offset)
        local hh = math.floor(offset / 3600)
        local mm = math.floor((offset % 3600) / 60)

        return os.date("%Y-%m-%dT%H:%M:%S") .. string.format("%s%02d:%02d", sign, hh, mm)
    end,
    { expr = true },
    { desc = "Insert ISO 8601 with TZ" }
)
