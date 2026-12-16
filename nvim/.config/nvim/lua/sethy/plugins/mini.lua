return {
    {
        "nvim-mini/mini.icons",
        lazy = true,
        opts = {},
        init = function()
            package.preload["nvim-web-devicons"] = function()
                require("mini.icons").mock_nvim_web_devicons()
                return package.loaded["nvim-web-devicons"]
            end
        end,
    },
    {
        "nvim-mini/mini.pairs",
        event = "InsertEnter",
        opts = {},
    },
    -- Surround
    {
        "nvim-mini/mini.surround",
        event = { "BufReadPre", "BufNewFile" },
        opts = {
            custom_surroundings = nil,
            -- gsa iw) surrounds a word. gsd removes. gsr replaces.
            mappings = {
                add = "gsa",
                delete = "gsd",
                find = "gsf",
                find_left = "gsF",
                highlight = "gsh",
                replace = "gsr",
                update_n_lines = "gsn",

                suffix_last = "l",
                suffix_next = "n",
            },
        },
    },
    -- Get rid of whitespace
    {
        "nvim-mini/mini.trailspace",
        event = { "BufReadPost", "BufNewFile" },
        config = function()
            local miniTrailspace = require("mini.trailspace")

            miniTrailspace.setup({
                only_in_normal_buffers = true,
            })
            vim.keymap.set("n", "<leader>cw", function() miniTrailspace.trim() end, { desc = "Erase Whitespace" })

            -- Ensure highlight never reappears by removing it on CursorMoved
            vim.api.nvim_create_autocmd("CursorMoved", {
                pattern = "*",
                callback = function()
                    require("mini.trailspace").unhighlight()
                end,
            })
        end,
    },
    -- Split & join
    {
        "nvim-mini/mini.splitjoin",
        config = function()
            local miniSplitJoin = require("mini.splitjoin")
            miniSplitJoin.setup({
                mappings = { toggle = "gS" },
            })
        end,
    },
    -- Mini Notify
    {
        "nvim-mini/mini.notify",
        config = function()
            require("mini.notify").setup({
                content = {
                    format = function(notif)
                        return notif.msg
                    end,
                },
                window = {
                    winblend = 0,
                    config = function()
                        return {
                            title = "",
                            anchor = "NE",
                            border = "rounded",
                            row = 1,
                            col = vim.o.columns - 1,
                        }
                    end,
                },
            })
            -- setup() alone is not enough: mini.notify only takes effect once it becomes vim.notify.
            vim.notify = require("mini.notify").make_notify()
        end
    },
}
