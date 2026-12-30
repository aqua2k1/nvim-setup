local colors = require("utils.colors")

vim.opt.showmode = false

-- Static lookup tables
local MODES = {
    n       = { "NORMAL",     "Normal" },
    no      = { "OP-PENDING", "OpPending" },
    nov     = { "OP-PENDING", "OpPending" },
    noV     = { "OP-PENDING", "OpPending" },
    ["no\22"] = { "OP-PENDING", "OpPending" },
    v       = { "VISUAL",     "Visual" },
    V       = { "V-LINE",     "Visual" },
    ["\22"] = { "V-BLOCK",    "Visual" },
    s       = { "SELECT",     "Select" },
    S       = { "S-LINE",     "Select" },
    ["\19"] = { "S-BLOCK",    "Select" },
    i       = { "INSERT",     "Insert" },
    R       = { "REPLACE",    "Replace" },
    Rv      = { "V-REPLACE",  "Replace" },
    c       = { "COMMAND",    "Command" },
    cv      = { "EX",         "Command" },
    ce      = { "EX",         "Command" },
    r       = { "PROMPT",     "Command" },
    rm      = { "MORE",       "Command" },
    t       = { "TERMINAL",   "Terminal" },
}

local ENCODINGS = {
    ["utf-8"]    = "U",
    ["utf-16le"] = "u",
    ["latin1"]   = "1",
}

local EOLS = {
    unix = ":",
    dos  = "\\",
    mac  = "/",
}

-- Highlights
local function setup_hl()
    for group, spec in pairs({
        Statusline              = { bg = colors.bg6 },
        StatuslineNC            = { fg = colors.fg6, bg = colors.bg6, reverse = false },
        StatuslineFile          = { fg = colors.white, bold = true },
        StatuslineModified      = { fg = colors.red, bold = true },
        StatuslineMode          = { fg = colors.white, bold = true },
        StatuslineModeNormal    = { fg = colors.white, bold = true },
        StatuslineModeInsert    = { fg = colors.green, bold = true },
        StatuslineModeVisual    = { fg = colors.blue, bold = true },
        StatuslineModeReplace   = { fg = colors.red, bold = true },
        StatuslineModeCommand   = { fg = colors.orange, bold = true },
        StatuslineModeTerminal  = { fg = colors.cyan, bold = true },
        StatuslineModeOpPending = { fg = colors.yellow, bold = true },
        StatuslineModeSelect    = { fg = colors.magenta, bold = true },
        StatuslineEncoding      = { fg = colors.green, bold = true },
        StatuslinePosition      = { fg = colors.white, bold = true },
    }) do
        vim.api.nvim_set_hl(0, group, spec)
    end
end

local function hl(group, text)
    return "%#" .. group .. "#" .. text
end

vim.api.nvim_create_autocmd("ColorScheme", {
    group = vim.api.nvim_create_augroup("user_statusline", { clear = true }),
    callback = setup_hl,
})
setup_hl()

-- Components
local components = {}

function components.mode()
    local spec = MODES[vim.fn.mode(1)] or MODES.n
    return hl("StatuslineMode" .. spec[2], spec[1])
end

function components.encoding()
    local enc = vim.bo.fileencoding
    if enc == "" then return "" end
    local mnemonic = ENCODINGS[enc] or enc:upper()
    local eol = EOLS[vim.bo.fileformat] or ":"
    return hl("StatuslineEncoding", mnemonic .. eol)
end

function components.file()
    local marks = hl("StatuslineModified", "%m%r")
    if vim.fn.winwidth(0) < 100 then
        return marks .. hl("StatuslineFile", " %t")
    end
    local path = vim.fn.fnamemodify(vim.fn.expand("%:p"), ":~")
    if path == "" then path = "[No Name]" end
    if vim.bo.buftype == "help" then path = "[Help] " .. path end
    return marks .. hl("StatuslineFile", " " .. path)
end

function components.position()
    local win = vim.fn.getwininfo(vim.fn.win_getid())[1]
    local total = math.max(vim.fn.line("$"), 1)
    local pct = math.floor((win.topline - 1) * 100 / total)
    return hl("StatuslinePosition", string.format("%d%%%% (%%l,%%{col('.')-1})", pct))
end

function components.filetype()
    local ft = vim.bo.filetype
    ft = ft == "" and "Fundamental" or ft:gsub("^%w", string.upper)
    return hl("StatuslineMode", "[(" .. ft .. ")]")
end

-- Render
local M = {}

local ORDER = { "mode", "encoding", "file", "position", "filetype" }

function M.render()
    local parts = {}
    for _, name in ipairs(ORDER) do
        local s = components[name]()
        if s ~= "" then
            parts[#parts + 1] = s
        end
    end
    return table.concat(parts, "  ") .. " "
end

vim.opt.statusline = "%!v:lua.require'statusline'.render()"

return M
