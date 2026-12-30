return {
    {
        "echasnovski/mini.surround",
        version = "*",
        keys = {
            { "sa", mode = { "n", "x" }, desc = "Add surrounding" },
            { "sd", mode = { "n", "x" }, desc = "Delete surrounding" },
            { "sr", mode = { "n", "x" }, desc = "Replace surrounding" },
            { "sf", mode = { "n", "x" }, desc = "Find surrounding (right)" },
            { "sF", mode = { "n", "x" }, desc = "Find surrounding (left)" },
            { "sh", mode = { "n", "x" }, desc = "Highlight surrounding" },
            { "sn", mode = { "n", "x" }, desc = "Update n_lines" },
        },
        opts = {
            mappings = {
                add = "sa",
                delete = "sd",
                find = "sf",
                find_left = "sF",
                highlight = "sh",
                replace = "sr",
                update_n_lines = "sn",
                suffix_last = "l",
                suffix_next = "n",
            },
        },
    },
    {
        "echasnovski/mini.pairs",
        version = "*",
        event = "InsertEnter",
        opts = {
            modes = { insert = true, command = true, terminal = false },
        },
    },
    {
        "echasnovski/mini.align",
        version = "*",
        keys = {
            { "ga", mode = { "n", "x" }, desc = "Align" },
            { "gA", mode = { "n", "x" }, desc = "Align with preview" },
        },
        opts = {},
    },
    {
        "echasnovski/mini.icons",
        version = "*",
        event = "VeryLazy",
        opts = {},
        config = function(_, opts)
            require("mini.icons").setup(opts)
            MiniIcons.mock_nvim_web_devicons()
        end,
    },
}
