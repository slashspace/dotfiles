return {
    -- Eldritch, recolored to the Ghostty linkarzu palette.
    {
        "eldritch-theme/eldritch.nvim",
        lazy = false,
        priority = 1000,
        config = function()
            local function apply()
            local light = require("sethy.appearance").is_light()
            vim.o.background = light and "light" or "dark"
            require("eldritch").setup({
                transparent = not light,
                terminal_colors = true,
                styles = {
                    comments = { italic = true },
                    keywords = { italic = false },
                    functions = {},
                    variables = {},
                    sidebars = "dark",
                    floats = "dark",
                },
                sidebars = { "qf", "help" },
                dim_inactive = false,
                lualine_bold = true,
                on_colors = function(colors)
                    if light then
                        colors.bg = "#eef1f5"
                        colors.bg_dark = "#e4e9ef"
                        colors.bg_highlight = "#e0e6ee"
                        colors.bg_visual = "#c5ced8"
                        colors.bg_search = "#e4d48a"
                        colors.bg_popup = "#ffffff"
                        colors.bg_sidebar = "#eef1f5"
                        colors.bg_float = "#ffffff"
                        colors.bg_statusline = "#e4e9ef"
                        colors.border = "#c9d1db"
                        colors.fg = "#1c2128"
                        colors.fg_dark = "#5c6672"
                        colors.fg_float = "#1c2128"
                        colors.comment = "#5c6672"
                        colors.fg_gutter = "#6a7380"
                        colors.fg_gutter_light = "#6a7380"
                        colors.terminal_black = "#c9d1db"
                        colors.cyan = "#0c6e88"
                        colors.green = "#0c7a40"
                        colors.yellow = "#8a6400"
                        colors.red = "#c44550"
                        colors.purple = "#5b3fd4"
                        colors.magenta = "#a832a0"
                        colors.pink = "#a832a0"
                        colors.orange = "#c45e0a"
                        colors.git.add = "#0c7a40"
                        colors.git.change = "#0c6e88"
                        colors.git.delete = "#c44550"
                        colors.gitSigns.add = "#0c7a40"
                        colors.gitSigns.change = "#0c6e88"
                        colors.gitSigns.delete = "#c44550"
                        return
                    end
                    colors.bg = "#0a0a0a"
                    colors.bg_dark = "#1f1f1f"
                    colors.bg_highlight = "#1f1f1f"
                    colors.bg_visual = "#3d3d3d"
                    colors.bg_search = "#3d3d3d"
                    colors.bg_popup = "#1f1f1f"
                    colors.bg_sidebar = "#1f1f1f"
                    colors.bg_float = "#1f1f1f"
                    colors.bg_statusline = "#1f1f1f"
                    colors.border = "#3d3d3d"
                    colors.fg = "#ffffff"
                    colors.fg_dark = "#b7bfce"
                    colors.fg_float = "#ffffff"
                    colors.comment = "#b7bfce"
                    colors.fg_gutter = "#525252"
                    colors.terminal_black = "#3d3d3d"
                    colors.cyan = "#04d1f9"
                    colors.green = "#37f499"
                    colors.yellow = "#f1fc79"
                    colors.red = "#f16c75"
                    colors.purple = "#987afb"
                    colors.magenta = "#fca6ff"
                    colors.pink = "#fca6ff"
                    colors.orange = "#e58f2a"
                    colors.git.add = "#37f499"
                    colors.git.change = "#04d1f9"
                    colors.git.delete = "#f16c75"
                    colors.gitSigns.add = "#37f499"
                    colors.gitSigns.change = "#04d1f9"
                    colors.gitSigns.delete = "#f16c75"
                end,
                on_highlights = function(hl, _)
                    local cursor = light and "#e24af5" or "#f94dff"
                    local paper = light and "#eef1f5" or "#0a0a0a"
                    local ink = light and "#1c2128" or "#ffffff"
                    hl.Cursor = { fg = paper, bg = cursor }
                    hl.Visual = { bg = light and "#c5ced8" or "#3d3d3d" }
                    hl.Search = { fg = ink, bg = light and "#e4d48a" or "#f1fc79" }
                    hl.IncSearch = { fg = paper, bg = light and "#a832a0" or "#fca6ff" }
                    if light then
                        hl.LineNr = { fg = "#6a7380" }
                        hl.CursorLineNr = { fg = "#0c7a40" }
                        hl.Comment = { fg = "#5c6672", italic = true }
                    end
                    local headings = light and {
                        { "1", "#a832a0" },
                        { "2", "#5b3fd4" },
                        { "3", "#0c6e88" },
                        { "4", "#0c7a40" },
                        { "5", "#8a6400" },
                        { "6", "#c44550" },
                    } or {
                        { "1", "#fca6ff" },
                        { "2", "#987afb" },
                        { "3", "#04d1f9" },
                        { "4", "#37f499" },
                        { "5", "#f1fc79" },
                        { "6", "#f16c75" },
                    }
                    for _, heading in ipairs(headings) do
                        hl["Headline" .. heading[1] .. "Fg"] = { fg = heading[2], bold = true }
                        hl["Headline" .. heading[1] .. "Bg"] = { fg = light and "#eef1f5" or "#0a0a0a", bg = heading[2], bold = true }
                    end
                end,
            })
            vim.cmd.colorscheme("eldritch")
            end
            apply()
            require("sethy.appearance").watch()
            vim.api.nvim_create_autocmd("User", {
                pattern = "AppearanceChanged",
                callback = function()
                    apply()
                    if type(_G.dotfiles_markdown_headings) == "function" then
                        _G.dotfiles_markdown_headings()
                    end
                end,
            })
        end,
    },
}
