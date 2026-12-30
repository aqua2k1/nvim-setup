-- Clipboard sync across local, SSH (OSC 52 copy + internal paste), and WSL

vim.opt.clipboard = "unnamedplus"

local is_wsl = vim.fn.has("wsl") == 1
    or (vim.uv.os_uname().release or ""):lower():find("microsoft", 1, true) ~= nil
local is_ssh = vim.env.SSH_CONNECTION ~= nil
    or vim.env.SSH_TTY ~= nil
    or vim.env.SSH_CLIENT ~= nil

if is_ssh then
    local osc52 = require("vim.ui.clipboard.osc52")
    local function paste()
        return { vim.fn.getreg("", 1, true), vim.fn.getregtype("") }
    end
    vim.g.clipboard = {
        name = "OSC 52",
        copy = { ["+"] = osc52.copy("+"), ["*"] = osc52.copy("*") },
        paste = { ["+"] = paste, ["*"] = paste },
    }
elseif is_wsl then
    if vim.fn.executable("win32yank.exe") == 1 then
        vim.g.clipboard = {
            name = "win32yank-wsl",
            copy = {
                ["+"] = { "win32yank.exe", "-i", "--crlf" },
                ["*"] = { "win32yank.exe", "-i", "--crlf" },
            },
            paste = {
                ["+"] = { "win32yank.exe", "-o", "--lf" },
                ["*"] = { "win32yank.exe", "-o", "--lf" },
            },
            cache_enabled = 0,
        }
    else
        vim.g.clipboard = {
            name = "xclip",
            copy = {
                ["+"] = { "xclip", "-quiet", "-i", "-selection", "clipboard" },
                ["*"] = { "xclip", "-quiet", "-i", "-selection", "primary" },
            },
            paste = {
                ["+"] = { "xclip", "-o", "-selection", "clipboard" },
                ["*"] = { "xclip", "-o", "-selection", "primary" },
            },
            cache_enabled = 1,
        }
    end
end
