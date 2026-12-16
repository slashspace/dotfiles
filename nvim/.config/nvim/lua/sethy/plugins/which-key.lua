return {
    "folke/which-key.nvim",
    event = "VeryLazy",
    opts = {
        preset = "helix",
        delay = 400,
    },
    config = function(_, opts)
        local wk = require("which-key")
        wk.setup(opts)
        wk.add({
            { "<leader>b", group = "Buffer" },
            { "<leader>c", group = "Code" },
            { "<leader>f", group = "Find" },
            { "<leader>g", group = "Git" },
            { "<leader>gh", group = "Hunks" },
            { "<leader>r", group = "Restart" },
            { "<leader>s", group = "Search" },
            { "<leader>u", group = "UI" },
            { "<leader>w", group = "Window" },
            { "<leader>x", group = "Diagnostics" },
            { "<leader><tab>", group = "Tabs" },
        })

        local toggle = require("snacks").toggle
        -- Same UI group LazyVim puts on Space u. No background toggle: this setup stays dark.
        toggle.option("spell", { name = "Spelling" }):map("<leader>us")
        toggle.option("wrap", { name = "Wrap" }):map("<leader>uw")
        toggle.option("relativenumber", { name = "Relative Number" }):map("<leader>uL")
        toggle.line_number():map("<leader>ul")
        toggle.option("conceallevel", {
            off = 0,
            on = vim.o.conceallevel > 0 and vim.o.conceallevel or 2,
            name = "Conceal",
        }):map("<leader>uc")
        toggle.treesitter():map("<leader>uT")
        toggle.inlay_hints():map("<leader>uh")
        toggle.diagnostics():map("<leader>ud")
        toggle.indent():map("<leader>ug")
        toggle.dim():map("<leader>uD")
        toggle.new({
            id = "format_buffer",
            name = "Format on Save (buffer)",
            get = function()
                return not vim.b.disable_autoformat
            end,
            set = function(state)
                vim.b.disable_autoformat = not state
            end,
        }):map("<leader>uf")
        toggle.new({
            id = "format_global",
            name = "Format on Save (global)",
            get = function()
                return not vim.g.disable_autoformat
            end,
            set = function(state)
                vim.g.disable_autoformat = not state
            end,
        }):map("<leader>uF")
    end,
}
