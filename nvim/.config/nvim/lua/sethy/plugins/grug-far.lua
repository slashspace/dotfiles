return {
  {
    "MagicDuck/grug-far.nvim",
    cmd = "GrugFar",
    keys = {
      {
        "<leader>sr",
        function()
          local prefills = {}
          if not vim.fn.mode():find("[vV]") then
            local word = vim.fn.expand("<cword>")
            if word ~= "" then
              prefills.search = word
            end
          end
          require("grug-far").open({
            transient = true,
            prefills = prefills,
            visualSelectionUsage = "prefill-search",
          })
        end,
        mode = { "n", "x" },
        desc = "Search and replace",
      },
    },
  },
}
