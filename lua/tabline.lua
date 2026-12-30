local colors = require("utils.colors")

-- Highlights
local function setup_hl()
    for group, spec in pairs({
        TabLine     = { fg = colors.fg7, bg = colors.bg7 },
        TabLineSel  = { fg = colors.white, bg = colors.bg2, bold = true },
        TabLineFill = { fg = colors.fg7, bg = colors.bg7 },
    }) do
        vim.api.nvim_set_hl(0, group, spec)
    end
end

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("user_tabline", { clear = true }),
    callback = setup_hl,
})
setup_hl()

-- Render
local function tab_item(index)
    local hl_group = index == vim.fn.tabpagenr() and "TabLineSel" or "TabLine"
    local bufnr = vim.fn.tabpagebuflist(index)[vim.fn.tabpagewinnr(index)]
    local name = vim.fn.fnamemodify(vim.fn.bufname(bufnr), ":t")
    if name == "" then name = "[No Name]" end
    return string.format("%%#%s#%%%dT %d: %s  ", hl_group, index, index, name)
end

local M = {}

function M.render()
    local items = {}
    for i = 1, vim.fn.tabpagenr("$") do
        items[i] = tab_item(i)
    end
    return table.concat(items) .. "%#TabLineFill#%T"
end

vim.opt.tabline = "%!v:lua.require'tabline'.render()"

return M
