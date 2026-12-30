local function bind(specs)
    for _, s in ipairs(specs) do
        vim.keymap.set(s[1], s[2], s[3], {
            silent = true,
            expr = s.expr,
            desc = s[4],
        })
    end
end

local function escape_and_clear_hlsearch()
    vim.cmd("noh")
    return "<Esc>"
end

local function qf_toggle()
    if vim.iter(vim.fn.getwininfo()):find(function(w) return w.quickfix == 1 end) then
        vim.cmd("cclose")
    elseif not vim.tbl_isempty(vim.fn.getqflist()) then
        vim.cmd("copen")
    end
end

local function qf_step(cmd, wrap_cmd)
    return function()
        if vim.tbl_isempty(vim.fn.getqflist()) then return end
        if not pcall(vim.cmd[cmd]) then vim.cmd[wrap_cmd]() end
    end
end

-- Motion
bind({
    { { "n", "x" },           "j",  "v:count==0?'gj':'j'", "Down",      expr = true },
    { { "n", "x" },           "k",  "v:count==0?'gk':'k'", "Up",        expr = true },
    { { "n", "v", "o" },      "gh", "^",                   "Line head" },
    { { "n", "v", "o" },      "gl", "$",                   "Line tail" },
    { { "n", "o", "x", "v" }, "gm", "%",                   "Match" },
})

-- Editing
bind({
    { { "i", "n", "s" },      "<Esc>", escape_and_clear_hlsearch,                   "Escape & clear hlsearch", expr = true },
    { "i",                    "<C-c>", "<Esc>",                                     "Escape" },
    { { "i", "x", "n", "s" }, "<C-s>", "<cmd>w<cr><esc>",                           "Save file" },
    { "n",                    "<C-c>", "<cmd>qa<cr>",                               "Quit all" },
    { "v",                    "<",     "<gv",                                       "Indent left" },
    { "v",                    ">",     ">gv",                                       "Indent right" },
    { "n",                    "gco",   "o<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>",  "Add comment below" },
    { "n",                    "gcO",   "O<esc>Vcx<esc><cmd>normal gcc<cr>fxa<bs>",  "Add comment above" },
})

-- Insert & cmdline navigation
bind({
    { "i",           "<C-h>", "<Left>",  "Left" },
    { { "i", "c" },  "<C-l>", "<Right>", "Right" },
    { { "i", "c" },  "<C-k>", "<Up>",    "Up" },
    { { "i", "c" },  "<C-j>", "<Down>",  "Down" },
    { "c",           "<C-b>", "<Left>",  "Cmdline left" },
    { "c",           "<C-f>", "<Right>", "Cmdline right" },
    { "c",           "<C-a>", "<Home>",  "Cmdline home" },
    { "c",           "<C-e>", "<End>",   "Cmdline end" },
    { "c",           "<C-d>", "<Del>",   "Cmdline delete" },
    { "c",           "<C-h>", "<BS>",    "Cmdline backspace" },
    { "c",           "<C-w>", "<C-S-w>", "Cmdline delete word" },
    { "c",           "<C-n>", "<Down>",  "Cmdline next history" },
    { "c",           "<C-p>", "<Up>",    "Cmdline prev history" },
})

-- Windows, tabs & buffers
bind({
    { "n", "<C-Up>",    "<cmd>resize +2<cr>",          "Increase window height" },
    { "n", "<C-Down>",  "<cmd>resize -2<cr>",          "Decrease window height" },
    { "n", "<C-Left>",  "<cmd>vertical resize -2<cr>", "Decrease window width" },
    { "n", "<C-Right>", "<cmd>vertical resize +2<cr>", "Increase window width" },
    { "n", "<C-w>t",    "<cmd>tab sbuffer<cr>",        "Open buffer in new tab" },
    { "n", "<leader>bv", "<cmd>vnew<cr>",              "Split vertical" },
    { "n", "<leader>bs", "<cmd>new<cr>",               "Split horizontal" },
    { "n", "<leader>bc", "<cmd>enew<cr>",              "New buffer" },
    { "n", "<leader>bd", "<cmd>bd!<cr>",               "Delete buffer" },
    { "n", "[b",         "<cmd>bprevious<cr>",         "Prev buffer" },
    { "n", "]b",         "<cmd>bnext<cr>",             "Next buffer" },
})

-- Quickfix & misc
bind({
    { "n", "<leader>q", qf_toggle,                 "Toggle quickfix" },
    { "n", "[q",        qf_step("cprev", "clast"), "Prev quickfix" },
    { "n", "]q",        qf_step("cnext", "cfirst"), "Next quickfix" },
    { "n", "<F10>",     "<cmd>Lazy<cr>",           "Lazy" },
})
