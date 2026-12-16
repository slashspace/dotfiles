return {
    -- HACK: docs @ https://github.com/folke/snacks.nvim/blob/main/docs
    {
        "folke/snacks.nvim",
        priority = 1000,
        lazy = false,
        -- NOTE: Options
        opts = {
            lazygit = {
                -- Same Linkarzu colors as lazygit/.config/lazygit/config.yml.
                -- Snacks appends its own theme after that file, so this copy is what Neovim shows.
                -- Note: snacks sets LG_CONFIG_FILE to (App Support config, snacks theme).
                -- The App Support config.yml is a symlink to ~/.config/lazygit/config.yml,
                -- so diffRenderers from that file are visible in lazygit opened from Neovim.
                config = {
                    os = { editPreset = "nvim-remote" },
                    gui = {
                        nerdFontsVersion = "3",
                        theme = {
                            activeBorderColor = { "#37f499", "bold" },
                            inactiveBorderColor = { "#525252" },
                            searchingActiveBorderColor = { "#9ad900", "bold" },
                            optionsTextColor = { "#04d1f9" },
                            selectedLineBgColor = { "#3d3d3d" },
                            inactiveViewSelectedLineBgColor = { "#1f1f1f" },
                            cherryPickedCommitFgColor = { "#37f499" },
                            cherryPickedCommitBgColor = { "#1f1f1f" },
                            markedBaseCommitFgColor = { "#04d1f9" },
                            markedBaseCommitBgColor = { "#1f1f1f" },
                            unstagedChangesColor = { "#f16c75" },
                            defaultFgColor = { "#ffffff" },
                        },
                    },
                },
            },
            notify = { enabled = false },
            notifier = { enabled = false },
            styles = {
                input = {
                    keys = {
                        n_esc = { "<C-c>", { "cmp_close", "cancel" }, mode = "n", expr = true },
                        i_esc = { "<C-c>", { "cmp_close", "stopinsert" }, mode = "i", expr = true },
                    },
                }
            },
            -- Snacks Modules
            input = {
                enabled = true,
            },
            -- Project tree. Opening a directory uses this instead of netrw.
            explorer = {
                enabled = true,
                replace_netrw = true,
            },
            indent = {
                enabled = true,
                animate = { enabled = false },
            },
            quickfile = {
                enabled = true,
                exclude = { "latex" },
            },
            -- HACK: read picker docs @ https://github.com/folke/snacks.nvim/blob/main/docs/picker.md
            picker = {
                enabled = true,
                matchers = {
                    frecency = true,
                    cwd_bonus = false,
                },
                exclude = {
                    ".git",
                    "node_modules",
                    "dist",
                    "build",
                },
                -- Dot directories are part of this repo. Gitignored files stay hidden.
                sources = {
                    files = { hidden = true },
                    grep = { hidden = true },
                    explorer = { hidden = true },
                },
                formatters = {
                    file = {
                        filename_first = true,
                        filename_only = false,
                        icon_width = 2,
                    },
                },
                layout = {
                    -- presets options : "default" , "ivy" , "ivy-split" , "telescope" , "vscode", "select" , "sidebar"
                    -- override picker layout in keymaps function as a param below
                    preset = "ivy",
                    cycle = false,
                },
                layouts = {
                    select = {
                            preview = false,
                            layout = {
                                backdrop = false,
                                width = 0.6,
                                min_width = 80,
                                height = 0.4,
                                min_height = 10,
                                box = "vertical",
                                border = "rounded",
                                title = "{title}",
                                title_pos = "center",
                                { win = "input", height = 1, border = "bottom" },
                                { win = "list", border = "none" },
                                { win = "preview", title = "{preview}", width = 0.6, height = 0.4, border = "top" },
                        }
                    },
                    telescope = {
                        reverse = true, -- set to false for search bar to be on top 
                        layout = {
                            box = "horizontal",
                            backdrop = false,
                            width = 0.8,
                            height = 0.9,
                            border = "none",
                            {
                                box = "vertical",
                                { win = "list", title = " Results ", title_pos = "center", border = "rounded" },
                                { win = "input", height = 1, border = "rounded", title = "{title} {live} {flags}", title_pos = "center" },
                            },
                            {
                                win = "preview",
                                title = "{preview:Preview}",
                                width = 0.50,
                                border = "rounded",
                                title_pos = "center",
                            },
                        },
                    },
                    ivy = {
                        layout = {
                            box = "vertical",
                            backdrop = false,
                            row = -1,
                            width = 0,
                            height = 0.7,
                            border = "top",
                            title = " {title} {live} {flags}",
                            title_pos = "left",
                            { win = "input", height = 1, border = "bottom" },
                            {
                                box = "horizontal",
                                { win = "list", border = "none" },
                                { win = "preview", title = "{preview}", width = 0.5, border = "left" },
                            },
                        },
                    },
                }
            },
            image = {
                enabled = function()
                    return vim.bo.filetype == "markdown"
                end,
                doc = {
                    float = false, -- show image on cursor hover
                    inline = false, -- show image inline
                    max_width = 50,
                    max_height = 30,
                    wo = {
                        wrap = false,
                    },
                },
                convert = {
                    notify = true,
                    command = "magick"
                },
                img_dirs = { "img", "images", "assets", "static", "public", "media", "attachments","Archives/All-Vault-Images/", "~/Library", "~/Downloads" },
            },
            dashboard = {
                enabled = true,
                sections = {
                    { section = "header" },
                    { section = "keys", gap = 1, padding = 1 },
                    { section = "startup" },
                    -- {
                    --     section = "terminal",
                    --     cmd = "ascii-image-converter ~/Desktop/Others/profile.png -C -c",
                    --     random = 15,
                    --     pane = 2,
                    --     indent = 15,
                    --     height = 20,
                    -- },
                },
            },
        },
        -- NOTE: Keymaps
        keys = {
            { "<leader><space>", function() require("snacks").picker.files() end, desc = "Find files" },
            { "<leader>/", function() require("snacks").picker.grep() end, desc = "Grep" },
            { "<leader>,", function() require("snacks").picker.buffers() end, desc = "Buffers" },

            { "<leader>ff", function() require("snacks").picker.files() end, desc = "Find files" },
            { "<leader>fb", function() require("snacks").picker.buffers() end, desc = "Find buffers" },
            { "<leader>f<Tab>", function()
                local items = {}
                for _, tab in ipairs(vim.api.nvim_list_tabpages()) do
                    local win = vim.api.nvim_tabpage_get_win(tab)
                    local buf = vim.api.nvim_win_get_buf(win)
                    local path = vim.api.nvim_buf_get_name(buf)
                    local name = path == "" and "[No Name]" or vim.fn.fnamemodify(path, ":~:.")
                    local current = tab == vim.api.nvim_get_current_tabpage() and " *" or ""
                    items[#items + 1] = {
                        text = vim.api.nvim_tabpage_get_number(tab) .. "  " .. name .. current,
                        file = path ~= "" and path or nil,
                        tabpage = tab,
                    }
                end
                require("snacks").picker.pick({
                    title = "Tabs",
                    items = items,
                    format = "text",
                    preview = "file",
                    confirm = function(picker, item)
                        picker:close()
                        if item and item.tabpage then
                            vim.api.nvim_set_current_tabpage(item.tabpage)
                        end
                    end,
                })
            end, desc = "Find tabs" },
            { "<leader>fg", function() require("snacks").picker.git_files() end, desc = "Git files" },
            { "<leader>fr", function() require("snacks").picker.recent() end, desc = "Recent files" },
            { "<leader>fp", function() require("snacks").picker.projects() end, desc = "Projects" },
            { "<leader>fc", function() require("snacks").picker.files({ cwd = vim.fn.expand("~/dotfiles/nvim/.config/nvim") }) end, desc = "Find nvim config" },

            { "<leader>sg", function() require("snacks").picker.grep() end, desc = "Grep" },
            { "<leader>sw", function() require("snacks").picker.grep_word() end, desc = "Grep word", mode = { "n", "x" } },
            { "<leader>ss", function() require("snacks").picker.lsp_symbols() end, desc = "Document symbols" },
            { "<leader>sS", function() require("snacks").picker.lsp_workspace_symbols() end, desc = "Workspace symbols" },
            { "<leader>sc", function() require("snacks").picker.commands() end, desc = "Commands" },
            { "<leader>sk", function() require("snacks").picker.keymaps({ layout = "ivy" }) end, desc = "Search keymaps" },
            { "<leader>sh", function() require("snacks").picker.help() end, desc = "Help pages" },
            { "<leader>sR", function() require("snacks").picker.resume() end, desc = "Resume last picker" },

            { "<leader>e", function() require("snacks").explorer() end, desc = "Project explorer" },
            { "<leader>bb", "<cmd>e #<cr>", desc = "Switch to other buffer" },
            { "<leader>bd", function() require("snacks").bufdelete() end, desc = "Delete buffer" },
            { "<leader>bo", function() require("snacks").bufdelete.other() end, desc = "Delete other buffers" },
            { "<leader>cR", function() require("snacks").rename.rename_file() end, desc = "Rename file" },

            { "<leader>gg", function() require("snacks").lazygit() end, desc = "Lazygit (repo)" },
            { "<leader>gG", function() require("snacks").lazygit({ cwd = vim.fn.getcwd() }) end, desc = "Lazygit (cwd)" },
            { "<leader>gl", function() require("snacks").lazygit.log() end, desc = "Lazygit log" },
            { "<leader>gf", function() require("snacks").lazygit.log_file() end, desc = "Lazygit file history" },
            { "<leader>gd", function() require("snacks").picker.git_diff() end, desc = "Git diff" },
            { "<leader>gs", function() require("snacks").picker.git_branches({ layout = "select" }) end, desc = "Git branches" },
        }
    },
    -- NOTE: todo comments w/ snacks
    {
        "folke/todo-comments.nvim",
        event = { "BufReadPre", "BufNewFile" },
        optional = true,
        keys = {
            { "<leader>st", function() require("snacks").picker.todo_comments() end, desc = "Todo" },
            { "<leader>sT", function() require("snacks").picker.todo_comments({ keywords = { "TODO","FORGETNOT","FIXME" } }) end, desc = "Todo / FIXME" },
        },
    }
}
