return {
    "nvim-lua/plenary.nvim", --  multiple plugins need
    "christoomey/vim-tmux-navigator", -- tmux & split window nav
    -- fixes undefined globals
    {
        "folke/lazydev.nvim",
        ft = "lua",
        opts = {
            library = {
                {
                    path = "${3rd}/plenary.nvim/lua",
                    words = { "plenary" },
                },
            },
        },
    },
}
