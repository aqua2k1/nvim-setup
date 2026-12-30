-- Native Neovim 0.13 auto-completion (path + buffer)

local last_dir = nil

local function path_complete(findstart, base)
    if findstart == 1 then
        local before = vim.api.nvim_get_current_line():sub(1, vim.api.nvim_win_get_cursor(0)[2])
        local dir, after_slash = before:match("([^%s\"'()<>%[%]%{%}]*/)()[^%s\"'()<>%[%]%{%}]*$")
        if not dir then
            last_dir = nil
            return -3
        end
        last_dir = dir
        return after_slash - 1
    end

    if not last_dir then return {} end
    local expanded = vim.fn.expand(last_dir)
    if vim.fn.isdirectory(expanded) ~= 1 then return {} end

    local show_hidden = base:sub(1, 1) == "."
    local items = {}
    for name, typ in vim.fs.dir(expanded) do
        if show_hidden or name:sub(1, 1) ~= "." then
            local is_dir = typ == "directory"
            local suffix = is_dir and "/" or ""
            items[#items + 1] = {
                word = name .. suffix,
                kind = is_dir and "Dir" or "File",
                menu = "[path]",
            }
        end
    end

    table.sort(items, function(a, b)
        if a.kind ~= b.kind then return a.kind == "Dir" end
        return a.word < b.word
    end)

    if base ~= "" then
        items = vim.fn.matchfuzzy(items, base, { key = "word" })
    end

    return { words = items, refresh = "always" }
end

_G._path_complete = path_complete

-- Options
for k, v in pairs({
    autocomplete      = true,
    autocompletedelay = 100,
    complete          = "Fv:lua._path_complete,.^5,w^5,b^5,u^5",
    completeopt       = "menuone,noselect,noinsert,fuzzy,nosort,popup",
    pumheight         = 15,
    wildoptions       = "pum,fuzzy",
}) do
    vim.opt[k] = v
end

-- Keymaps (popup-aware navigation & super-tab)
local function pum_or(pum_key, fallback)
    return function()
        return vim.fn.pumvisible() == 1 and pum_key or fallback
    end
end

local function pum_tab()
    if vim.fn.pumvisible() == 0 then return "<Tab>" end
    return vim.fn.complete_info({ "selected" }).selected ~= -1 and "<C-y>" or "<C-n>"
end

vim.keymap.set("i", "<C-j>", pum_or("<C-n>", "<Down>"), { expr = true, silent = true, desc = "Next completion / Down" })
vim.keymap.set("i", "<C-k>", pum_or("<C-p>", "<Up>"),   { expr = true, silent = true, desc = "Prev completion / Up" })
vim.keymap.set("i", "<Tab>", pum_tab,                   { expr = true, silent = true, desc = "Accept / next completion" })
