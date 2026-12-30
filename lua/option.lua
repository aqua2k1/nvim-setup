vim.loader.enable()

vim.g.mapleader = " "
vim.g.maplocalleader = " "

local function append(val)
    return { _append = val }
end

local function set_opts(opts)
    for k, v in pairs(opts) do
        if type(v) == "table" and v._append ~= nil then
            vim.opt[k]:append(v._append)
        else
            vim.opt[k] = v
        end
    end
end

-- Editing & indentation
set_opts({
    shiftwidth = 4,
    tabstop = 4,
    expandtab = true,
    linebreak = true,
    undofile = true,
    confirm = true,
    exrc = true,
    mouse = "a",
    wildignore = append({ ".DS_Store" }),
})

-- Search & timing
set_opts({
    ignorecase = true,
    smartcase = true,
    updatetime = 300,
    timeoutlen = 600,
    ttimeoutlen = 10,
    grepprg = "rg --vimgrep",
    grepformat = "%f:%l:%c:%m",
})

-- UI & windows
set_opts({
    number = true,
    relativenumber = true,
    cursorline = true,
    signcolumn = "auto",
    laststatus = 3,
    splitbelow = true,
    splitright = true,
    splitkeep = "screen",
    winborder = "rounded",
    diffopt = append("vertical,context:99"),
    shortmess = append({ I = true, w = true, s = true }),
    fillchars = {
        foldopen = "",
        foldclose = "",
        fold = " ",
        foldsep = " ",
        diff = "╱",
        eob = " ",
    },
})

-- Disable unused providers
for _, provider in ipairs({ "python3", "ruby", "perl", "node" }) do
    vim.g["loaded_" .. provider .. "_provider"] = 0
end

-- Neovide GUI font
if vim.g.neovide_version then
    vim.opt.guifont = "FiraCode\\ Nerd\\ Font:h12"
end
