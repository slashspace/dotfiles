return {
    "sindrets/diffview.nvim",
    cmd = { "DiffviewOpen", "DiffviewClose", "DiffviewFileHistory" },
    keys = {
        { "<leader>gv", "<cmd>DiffviewOpen<cr>", desc = "Open split diff" },
        { "<leader>gH", "<cmd>DiffviewFileHistory<cr>", desc = "File history diff" },
        { "<leader>gx", "<cmd>DiffviewClose<cr>", desc = "Close split diff" },
    },
}
