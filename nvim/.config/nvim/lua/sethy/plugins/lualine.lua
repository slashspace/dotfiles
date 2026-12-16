return {
	"nvim-lualine/lualine.nvim",
	dependencies = { "nvim-tree/nvim-web-devicons" },
	config = function()
		local lualine = require("lualine")
		local lazy_status = require("lazy.status") -- to configure lazy pending updates count

        local colors = {
            bg = "#0a0a0a",
            -- NONE follows the terminal, so the bar glasses with the window.
            -- The mode pill keeps its own color and stays solid.
            surface = "NONE",
            fg = "#ffffff",
            grey = "#b7bfce",
            green = "#37f499",
            cyan = "#04d1f9",
            purple = "#987afb",
            red = "#e58f2a",
            yellow = "#9ad900",
            error = "#f16c75",
            warn = "#f1fc79",
        }
		local my_lualine_theme = {
			normal = {
				a = { fg = colors.bg, bg = colors.green, gui = "bold" },
				b = { fg = colors.fg, bg = colors.surface },
				c = { fg = colors.fg, bg = colors.surface },
			},
			insert = {
				a = { fg = colors.bg, bg = colors.cyan, gui = "bold" },
				b = { fg = colors.fg, bg = colors.surface },
			},
			visual = {
				a = { fg = colors.bg, bg = colors.purple, gui = "bold" },
				b = { fg = colors.fg, bg = colors.surface },
			},
			replace = {
				a = { fg = colors.bg, bg = colors.red, gui = "bold" },
				b = { fg = colors.fg, bg = colors.surface },
			},
			command = {
				a = { fg = colors.bg, bg = colors.yellow, gui = "bold" },
				b = { fg = colors.fg, bg = colors.surface },
			},
			inactive = {
				a = { fg = colors.grey, bg = colors.surface },
				b = { fg = colors.grey, bg = colors.surface },
				c = { fg = colors.grey, bg = colors.surface },
			},
		}

        local mode = {
            "mode",
            separator = { right = "" },
        }

        local diff = {
            "diff",
            colored = true,
            symbols = { added = " ", modified = " ", removed = " " },
        }

        -- The filename lives in the winbar at the top (core/options.lua).
        local diagnostics = {
            "diagnostics",
            sources = { "nvim_diagnostic" },
            sections = { "error", "warn", "info", "hint" },
            symbols = { error = " ", warn = " ", info = " ", hint = "󰠠 " },
            colored = true,
            update_in_insert = false,
            always_visible = false,
            diagnostics_color = {
                error = { fg = colors.error },
                warn = { fg = colors.warn },
                info = { fg = colors.cyan },
                hint = { fg = colors.green },
            },
        }

        local branch = {
            "branch",
            icon = { "", color = { fg = "#04d1f9" } },
            separator = { right = "" },
        }


		lualine.setup({
            icons_enabled = true,
			options = {
				theme = my_lualine_theme,
				component_separators = { left = "", right = "" },
				section_separators = { left = "", right = "" },
			},
			sections = {
                lualine_a = { mode },
                lualine_b = { branch },
                lualine_c = { diff, diagnostics },
				lualine_x = {
					{
						lazy_status.updates,
						cond = lazy_status.has_updates,
						color = { fg = colors.yellow },
					},
					{ "filetype" },
				},
				lualine_y = {
					{ "progress", separator = " ", padding = { left = 1, right = 0 } },
					{ "location", padding = { left = 0, right = 1 } },
				},
				lualine_z = {},
			},
		})
	end,
}
