return {
    "olrtg/nvim-emmet",
    config = function()
        vim.api.nvim_create_autocmd("FileType", {
            pattern = { "html", "css", "scss", "less", "javascriptreact", "typescriptreact", "vue", "svelte" },
            callback = function(ev)
                vim.keymap.set({ "n", "v" }, "<leader>ce", function()
                    require("nvim-emmet").wrap_with_abbreviation()
                end, { buffer = ev.buf, desc = "Emmet wrap" })
            end,
        })
    end,
}
