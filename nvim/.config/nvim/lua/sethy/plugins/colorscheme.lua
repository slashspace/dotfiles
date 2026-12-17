return {
  -- Eldritch, with the same color assignment as linkarzu's eldritch.lua.
  {
    "eldritch-theme/eldritch.nvim",
    lazy = false,
    priority = 1000,
    config = function()
      local c = {
        pink = "#fca6ff",
        green = "#37f499",
        cyan = "#04d1f9",
        purple = "#987afb",
        yellow = "#9ad900",
        orange = "#05ff23",
        codeblock = "#1f1f1f",
        red = "#e58f2a",
        comment = "#b7bfce",
        bg = "#0a0a0a",
        error = "#f16c75",
        warn = "#f1fc79",
        cursorline = "#3d3d3d",
        fg = "#ffffff",
        selection = "#e9b3fd",
        status = "#141414",
        h1 = "#2d244b",
        h2 = "#10492d",
        h3 = "#013e4a",
        h4 = "#4b314c",
        h5 = "#1e2b00",
        h6 = "#2d1c08",
        cursor = "#f94dff",
        heading_fg = "#0d1116",
      }

      require("eldritch").setup({
        transparent = true,
        terminal_colors = true,
        styles = {
          comments = { italic = true },
          keywords = { italic = true },
          functions = {},
          variables = {},
          sidebars = "transparent",
          floats = "transparent",
        },
        sidebars = { "qf", "help" },
        dim_inactive = false,
        on_colors = function(colors)
          local mapped = {
            bg = c.bg,
            fg = c.fg,
            selection = c.selection,
            comment = c.comment,
            red = c.red,
            orange = c.orange,
            yellow = c.yellow,
            green = c.green,
            purple = c.purple,
            cyan = c.cyan,
            pink = c.pink,
            bright_red = c.red,
            bright_green = c.green,
            bright_yellow = c.yellow,
            bright_blue = c.purple,
            bright_magenta = c.pink,
            bright_cyan = c.cyan,
            bright_white = c.fg,
            menu = c.bg,
            visual = c.selection,
            gutter_fg = c.selection,
            nontext = c.selection,
            white = c.fg,
            black = c.bg,
            git = { change = c.cyan, add = c.green, delete = c.error },
            gitSigns = { change = c.cyan, add = c.green, delete = c.error },
            bg_dark = c.cursorline,
            bg_highlight = c.status,
            terminal_black = c.cursorline,
            fg_dark = c.fg,
            fg_gutter = c.cursorline,
            dark3 = c.cursorline,
            dark5 = c.cursorline,
            bg_visual = c.selection,
            dark_cyan = c.cyan,
            magenta = c.pink,
            magenta2 = c.pink,
            magenta3 = c.pink,
            dark_yellow = c.yellow,
            dark_green = c.green,
          }
          for key, value in pairs(mapped) do
            colors[key] = value
          end
        end,
        on_highlights = function(hl, _)
          local mapped = {
            DiffChange = { bg = c.cyan, fg = "black" },
            DiffDelete = { bg = c.error, fg = "black" },
            DiffAdd = { bg = c.green, fg = "black" },
            CursorLine = { bg = c.cursorline },
            LineNr = { fg = c.selection },
            Cursor = { bg = c.cursor },
            lCursor = { bg = c.cursor },
            CursorIM = { bg = c.cursor },
            ["@markup.strong"] = { fg = c.cursor, bold = true },
            ["@markup.raw.markdown_inline"] = { fg = c.pink },
            Folded = { bg = "NONE" },
            SpellBad = { sp = c.error, undercurl = true, bold = true, italic = true },
            SpellCap = { sp = c.warn, undercurl = true, bold = true, italic = true },
            SpellLocal = { sp = c.warn, undercurl = true, bold = true, italic = true },
            SpellRare = { sp = c.purple, undercurl = true, bold = true, italic = true },
            RenderMarkdownCode = { bg = c.codeblock },
            RenderMarkdownQuote = { fg = c.warn },
            TreesitterContext = { sp = c.bg },
            NormalFloat = { bg = "NONE" },
            FloatBorder = { fg = c.green, bg = "NONE" },
            MiniNotifyBorder = { fg = c.green, bg = "NONE" },
            MiniNotifyNormal = { fg = c.fg, bg = "NONE" },
            MiniNotifyTitle = { fg = c.green, bg = "NONE" },
            FloatTitle = { fg = c.green, bg = "NONE" },
            FloatFooter = { fg = c.green, bg = "NONE" },
            Visual = { bg = c.selection, fg = c.bg },
            PreProc = { fg = c.orange },
            ["@operator"] = { fg = c.green },
            DiagnosticVirtualTextError = { bg = c.error, fg = c.bg },
            DiagnosticVirtualTextWarn = { bg = c.h4, fg = c.bg },
            DiagnosticVirtualTextInfo = { bg = c.h1, fg = c.bg },
            DiagnosticVirtualTextHint = { bg = c.green, fg = c.bg },
            DiagnosticVirtualTextOk = { bg = c.selection, fg = c.bg },
            DiagnosticInfo = { fg = c.cyan },
            DiagnosticHint = { fg = c.green },
            -- Eldritch paints inlay hints as a cyan chip. Use the comment color, no background.
            LspInlayHint = { fg = c.comment, bg = "NONE", italic = true },
            MiniIconsGrey = { fg = c.comment },
            MiniIconsGreen = { fg = c.green },
            MiniIconsCyan = { fg = c.cyan },
            MiniIconsAzure = { fg = c.cyan },
            MiniIconsBlue = { fg = c.purple },
            MiniIconsPurple = { fg = c.purple },
            MiniIconsYellow = { fg = c.yellow },
            MiniIconsOrange = { fg = c.red },
            MiniIconsRed = { fg = c.error },
            DiagnosticWarn = { fg = c.warn },
            DiagnosticOk = { fg = c.purple },
            DiagnosticError = { fg = c.error },
            ColorColumn = { bg = c.cursorline },
            StatusLine = { bg = "NONE" },
            -- The winbar sits on the same glass. WinBar1 is the modified flag and
            -- the path, WinBar3 is the filename.
            WinBar = { bg = "NONE" },
            WinBarNC = { bg = "NONE" },
            WinBar1 = { fg = c.cyan },
            WinBar3 = { fg = c.cursor, bold = true },
            TabLine = { fg = c.comment, bg = "NONE" },
            TabLineFill = { bg = "NONE" },
            TabLineSel = { fg = c.bg, bg = c.green, bold = true },
            BlinkCmpKindDict = { fg = c.selection },
            TroubleNormal = { bg = "NONE" },
            TroubleNormalNC = { bg = "NONE" },
            -- Untracked and ignored names used NonText (#3d3d3d) and disappeared on #0a0a0a.
            SnacksPickerGitStatusUntracked = { fg = c.comment },
            SnacksPickerGitStatusIgnored = { fg = c.comment },
            SnacksPickerPathIgnored = { fg = c.comment },
            SnacksPickerPathHidden = { fg = c.comment },
          }
          -- Picker and file tree follow the terminal background, so Ghostty's
          -- window opacity applies. The current row stays a solid gray.
          local picker_body = { fg = c.fg, bg = "NONE" }
          local picker_border = { fg = c.green, bg = "NONE" }
          local picker_line = { fg = c.fg, bg = c.cursorline }
          for _, name in ipairs({
            "SnacksPicker",
            "SnacksPickerList",
            "SnacksPickerInput",
            "SnacksPickerPreview",
            "SnacksPickerBox",
          }) do
            mapped[name] = picker_body
            mapped[name .. "Border"] = picker_border
            mapped[name .. "Title"] = name == "SnacksPickerPreview" and { fg = c.cyan, bg = "NONE" } or picker_border
            mapped[name .. "Footer"] = picker_border
            mapped[name .. "CursorLine"] = picker_line
          end
          for i, bg in ipairs({ c.h1, c.h2, c.h3, c.h4, c.h5, c.h6 }) do
            mapped["Headline" .. i .. "Bg"] = { fg = c.heading_fg, bg = bg }
          end
          for group, props in pairs(mapped) do
            hl[group] = props
          end
        end,
      })
      -- setup() only configures; this actually applies the theme.
      vim.cmd.colorscheme("eldritch")
    end,
  },
}
