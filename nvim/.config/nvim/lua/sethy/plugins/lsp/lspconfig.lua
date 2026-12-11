return {
    "neovim/nvim-lspconfig",
    event = { "BufReadPre", "BufNewFile" },
    dependencies = {
        "saghen/blink.cmp",
    },
    config = function()
        -- NOTE: LSP Custom Keybinds
        vim.api.nvim_create_autocmd("LspAttach", {
            group = vim.api.nvim_create_augroup("UserLspConfig", { clear = true }),
            callback = function(ev)
                -- Buffer local mappings
                local opts = { buffer = ev.buf, silent = true }

                -- Keymaps
                opts.desc = "Show LSP references"
                vim.keymap.set("n", "grr", function() require("snacks").picker.lsp_references() end, opts)

                opts.desc = "Go to declaration"
                vim.keymap.set("n", "gD", vim.lsp.buf.declaration, opts)

                opts.desc = "Show LSP definitions"
                vim.keymap.set("n", "gd", function() require("snacks").picker.lsp_definitions() end, opts)

                opts.desc = "Show LSP implementations"
                vim.keymap.set("n", "gri", function() require("snacks").picker.lsp_implementations() end, opts)

                opts.desc = "Show LSP type definitions"
                vim.keymap.set("n", "grt", function() require("snacks").picker.lsp_type_definitions() end, opts)

                opts.desc = "Code action"
                vim.keymap.set({ "n", "v" }, "gra", function() vim.lsp.buf.code_action() end, opts)
                vim.keymap.set({ "n", "v" }, "<leader>ca", function() vim.lsp.buf.code_action() end, opts)

                opts.desc = "Rename"
                vim.keymap.set("n", "grn", vim.lsp.buf.rename, opts)
                vim.keymap.set("n", "<leader>cr", vim.lsp.buf.rename, opts)

                opts.desc = "Line diagnostics"
                vim.keymap.set("n", "<leader>cd", function() vim.diagnostic.open_float() end, opts)

                opts.desc = "Hover"
                vim.keymap.set("n", "K", function()
                    vim.lsp.buf.hover({ border = "rounded" })
                end, opts)

                opts.desc = "Signature help"
                vim.keymap.set("i", "<C-h>", function() vim.lsp.buf.signature_help() end, opts)
                vim.keymap.set("i", "<C-s>", function() vim.lsp.buf.signature_help() end, opts)

                opts.desc = "Toggle inlay hints"
                vim.keymap.set("n", "<leader>uh", function()
                    local enabled = vim.lsp.inlay_hint.is_enabled({ bufnr = ev.buf })
                    vim.lsp.inlay_hint.enable(not enabled, { bufnr = ev.buf })
                end, opts)

                vim.lsp.inlay_hint.enable(true, { bufnr = ev.buf })
            end,
        })

        -- NOTE: Diagnostic Setup
        -- Define sign icons for each severity
        local signs = {
            [vim.diagnostic.severity.ERROR] = " ",
            [vim.diagnostic.severity.WARN] = " ",
            [vim.diagnostic.severity.HINT] = "󰠠 ",
            [vim.diagnostic.severity.INFO] = " ",
        }
        -- update diagnostic config function
        vim.diagnostic.config({
            signs = { text = signs },
            virtual_text = true,
            underline = true,
            update_in_insert = false,
            float = {
                focusable = false,
                style = "minimal",
                border = "rounded",
                source = true,
            },
        })

        -- NOTE: Setup servers
        local capabilities = vim.lsp.protocol.make_client_capabilities()
        -- blink cmp
        capabilities = require("blink.cmp").get_lsp_capabilities(capabilities)

        -- Global LSP settings (applied to all servers)
        vim.lsp.config('*', {
            capabilities = capabilities,
        })

        -- Configure and enable LSP servers
        -- lua_ls
        vim.lsp.config("lua_ls", {
            settings = {
                Lua = {
                    diagnostics = {
                        globals = { "vim" },
                    },
                    completion = {
                        callSnippet = "Replace",
                    },
                    workspace = {
                        library = {
                            [vim.fn.expand("$VIMRUNTIME/lua")] = true,
                            [vim.fn.stdpath("config") .. "/lua"] = true,
                        },
                    },
                },
            },
        })

        -- emmet_language_server
        vim.lsp.config("emmet_language_server", {
            filetypes = {
                "css",
                "html",
                "javascript",
                "javascriptreact",
                "less",
                "sass",
                "scss",
                "svelte",
                "typescriptreact",
            },
            init_options = {
                includeLanguages = {},
                excludeLanguages = {},
                extensionsPath = {},
                preferences = {},
                showAbbreviationSuggestions = true,
                showExpandedAbbreviation = "always",
                showSuggestionsAsSnippets = false,
                syntaxProfiles = {},
                variables = {},
            },
        })

        -- ts_ls (TypeScript/JavaScript)
        vim.lsp.config("ts_ls", {
            filetypes = {
                "javascript",
                "javascriptreact",
                "typescript",
                "typescriptreact",
            },
            single_file_support = true,
            init_options = {
                preferences = {
                    includeCompletionsForModuleExports = true,
                    includeCompletionsForImportStatements = true,
                },
            },
            settings = {
                typescript = {
                    inlayHints = {
                        includeInlayParameterNameHints = "all",
                        includeInlayVariableTypeHints = true,
                        includeInlayFunctionParameterTypeHints = true,
                    },
                },
                javascript = {
                    validate = {
                        enable = true,
                    },
                    inlayHints = {
                        includeInlayParameterNameHints = "all",
                        includeInlayVariableTypeHints = true,
                    },
                },
            },
        })

        -- Rust is started by rustaceanvim, with clippy. Inlay hints still turn on here.

        -- gopls
        vim.lsp.config("gopls", {
            settings = {
                gopls = {
                    analyses = {
                        unusedparams = true,
                    },
                    staticcheck = true,
                    gofumpt = true,
                },
            },
        })

        -- css
        vim.lsp.config("cssls", {
          filetypes = { "css", "scss", "less" },
          init_options = { provideFormatter = true },
          single_file_support = true,
          settings = {
            css = {
              lint = {
                unknownAtRules = "ignore",
              },
              validate = true
            },
            scss = {
              lint = {
                unknownAtRules = "ignore"
              },
              validate = true
            },
            less = {
              lint = {
                unknownAtRules = "ignore"
              },
              validate = true
            },
          },
        })

        -- tailwind
        vim.lsp.config("tailwindcss", {
            filetypes = {
                "html",
                "css",
                "javascript",
                "typescript",
                "javascriptreact",
                "typescriptreact",
                "svelte",
                "vue",
                "astro",
            },
            init_options = {
                userLanguages = {
                    astro = "html",
                },
            },
        })

        -- astro
        vim.lsp.config("astro", {
            filetypes = { "astro" },

            init_options = {
                typescript = {
                    tsdk = vim.fn.stdpath("data") .. "/mason/packages/typescript-language-server/node_modules/typescript/lib"
                }
            },
        })

        -- Instead of using mason enable all configured LSP via `automatic_enable=true`
        -- Prefer more control by enable manual server call below via vim.lsp.enable("")
        -- mason config: lua/sethy/plugins/lsp/mason.lua:22
        vim.lsp.enable({
            "lua_ls",
            "cssls",
            "emmet_language_server",
            "ts_ls",
            "gopls",
            "astro",
            "tailwindcss",
            "marksman",
        })
    end,
}
