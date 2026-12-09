return {
    "windwp/nvim-autopairs",
    event = { "InsertEnter" },
    config = function()
        local autopairs = require("nvim-autopairs") -- import nvim-autopairs

        -- setup autopairs
        autopairs.setup({
            enable_afterquote = false, check_ts = true, -- treesitter enabled
            ts_config = {
                lua = { "string" },
                java = false,
            },
        })
    end,
}
