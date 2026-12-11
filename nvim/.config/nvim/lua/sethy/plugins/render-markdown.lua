return {
    "MeanderingProgrammer/render-markdown.nvim",
    enabled = true,
    dependencies = {
        "nvim-treesitter/nvim-treesitter",
        "nvim-tree/nvim-web-devicons"
    },
    ---@module 'render-markdown'
    ft = { "markdown", "norg", "rmd", "org" },
    opts = {
        restart_highlighter = true,
        heading = {
            sign = false,
            icons = { "󰎤 ", "󰎧 ", "󰎪 ", "󰎭 ", "󰎱 ", "󰎳 " },
            backgrounds = {
                "Headline1Bg",
                "Headline2Bg",
                "Headline3Bg",
                "Headline4Bg",
                "Headline5Bg",
                "Headline6Bg",
            },
            foregrounds = {
                "Headline1Fg",
                "Headline2Fg",
                "Headline3Fg",
                "Headline4Fg",
                "Headline5Fg",
                "Headline6Fg",
            },
        },
        code = {
            sign = false,
            -- Solid code block plus the language name. Inline code stays pink.
            style = "full",
            inline = false,
        },
        bullet = {
            enabled = true,
        },
        checkbox = {
            enabled = true,
            position = "inline",
            unchecked = {
                icon = " 󰄱 ",
                highlight = "RenderMarkdownUnchecked",
                scope_highlight = nil,
            },
            checked = {
                icon = " 󰱒 ",
                highlight = "RenderMarkdownChecked",
                scope_highlight = nil,
            },
        },
        html = {
            comment = {
                conceal = false,
            },
        },
    },
}
