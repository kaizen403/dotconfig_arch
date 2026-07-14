-- This script solves the Kitty animation pausing issue in Neovim.
-- Since Neovim uses a highly optimized screen diffing engine, `redraw!` alone
-- doesn't send bytes to Kitty if the visual screen hasn't changed.
-- We solve this by creating a 1x1 invisible floating window and rapidly swapping
-- a normal Space with a Non-Breaking Space. Neovim sees the text change and
-- sends the new character to Kitty, forcing Kitty to render a new frame!

if vim.g.kitty_shader_animate_started then return end
vim.g.kitty_shader_animate_started = true

local buf = vim.api.nvim_create_buf(false, true)
local win = vim.api.nvim_open_win(buf, false, {
    relative = 'editor',
    width = 1,
    height = 1,
    row = vim.o.lines - 1,
    col = vim.o.columns - 1,
    style = 'minimal',
    focusable = false,
    noautocmd = true,
    zindex = 1
})

-- Attempt to make it transparent so it doesn't cover anything up
pcall(vim.api.nvim_win_set_option, win, 'winblend', 100)

local toggle = false
local timer = vim.uv.new_timer()
timer:start(1000, 33, vim.schedule_wrap(function()
    if not vim.api.nvim_win_is_valid(win) then return end
    toggle = not toggle
    
    -- Toggle between Space (U+0020) and Non-Breaking Space (U+00A0)
    local char = toggle and " " or "\194\160"
    
    vim.api.nvim_buf_set_lines(buf, 0, -1, false, {char})
    
    if vim.api.nvim_get_mode().mode ~= 'c' then
        vim.cmd("redraw")
    end
end))

-- Keep the invisible window tucked in the bottom right corner when resizing
vim.api.nvim_create_autocmd("VimResized", {
    callback = function()
        if vim.api.nvim_win_is_valid(win) then
            vim.api.nvim_win_set_config(win, {
                relative = 'editor',
                row = vim.o.lines - 1,
                col = vim.o.columns - 1,
            })
        end
    end
})