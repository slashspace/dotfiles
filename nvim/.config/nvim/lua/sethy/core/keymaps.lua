local opts = { noremap = true, silent = true }

vim.g.mapleader = " "

-- Line moves use Alt so visual J still joins lines.
vim.keymap.set("n", "<A-j>", "<cmd>execute 'move .+' . v:count1<cr>==", { desc = "Move line down" })
vim.keymap.set("n", "<A-k>", "<cmd>execute 'move .-' . (v:count1 + 1)<cr>==", { desc = "Move line up" })
vim.keymap.set("i", "<A-j>", "<esc><cmd>m .+1<cr>==gi", { desc = "Move line down" })
vim.keymap.set("i", "<A-k>", "<esc><cmd>m .-2<cr>==gi", { desc = "Move line up" })
vim.keymap.set("v", "<A-j>", ":<C-u>execute \"'<,'>move '>+\" . v:count1<cr>gv=gv", { desc = "Move selection down" })
vim.keymap.set("v", "<A-k>", ":<C-u>execute \"'<,'>move '<-\" . (v:count1 + 1)<cr>gv=gv", { desc = "Move selection up" })

vim.keymap.set("n", "J", "mzJ`z")
vim.keymap.set("n", "<C-d>", "<C-d>zz", { desc = "move down in buffer with cursor centered" })
vim.keymap.set("n", "<C-u>", "<C-u>zz", { desc = "move up in buffer with cursor centered" })
vim.keymap.set("n", "n", "nzzzv")
vim.keymap.set("n", "N", "Nzzzv")

vim.keymap.set("v", "<", "<gv", opts)
vim.keymap.set("v", ">", ">gv", opts)

-- paste over selection without loosing yanked
vim.keymap.set("x", "p", [["_dP]])

vim.keymap.set("i", "<C-c>", "<Esc>")
vim.keymap.set("n", "<C-c>", ":nohl<CR>", { desc = "Clear search hl", silent = true })

-- Replace the word cursor is on globally
vim.keymap.set("n", "<leader>sr", [[:%s/\<<C-r><C-w>\>/<C-r><C-w>/gI<Left><Left><Left>]], { desc = "Replace word under cursor" })
-- Executes shell command from in here making file executable
vim.keymap.set("n", "<leader>X", "<cmd>!chmod +x %<CR>", { silent = true, desc = "makes file executable" })

-- Agent stays in a terminal split. Herdr can hold the same command outside Neovim.
vim.keymap.set("n", "<leader>ao", function()
    vim.cmd("botright vsplit | terminal opencode")
end, { desc = "Open opencode in a terminal split" })

local function cycle_buffer(step)
    local buffers = vim.tbl_filter(function(buf)
        return vim.bo[buf].buflisted and vim.bo[buf].buftype == ""
    end, vim.api.nvim_list_bufs())
    if #buffers == 0 then
        return
    end
    local current = vim.api.nvim_get_current_buf()
    local index
    for i, buf in ipairs(buffers) do
        if buf == current then
            index = i
            break
        end
    end
    local target = index
        and buffers[((index - 1 + step) % #buffers) + 1]
        or (step > 0 and buffers[1] or buffers[#buffers])
    if target ~= current then
        vim.api.nvim_set_current_buf(target)
    end
end

vim.keymap.set("n", "]b", function() cycle_buffer(1) end, { desc = "Next buffer" })
vim.keymap.set("n", "[b", function() cycle_buffer(-1) end, { desc = "Previous buffer" })

vim.keymap.set("n", "<leader><tab><tab>", "<cmd>tabnew<CR>", { desc = "New tab" })
vim.keymap.set("n", "<leader><tab>d", "<cmd>tabclose<CR>", { desc = "Close tab" })
vim.keymap.set("n", "<leader><tab>]", "<cmd>tabnext<CR>", { desc = "Next tab" })
vim.keymap.set("n", "<leader><tab>[", "<cmd>tabprevious<CR>", { desc = "Previous tab" })

vim.keymap.set("n", "<leader>|", "<C-w>v", { desc = "Split window right" })
vim.keymap.set("n", "<leader>-", "<C-w>s", { desc = "Split window below" })
vim.keymap.set("n", "<leader>wd", "<C-w>c", { desc = "Close window" })

vim.keymap.set("n", "<leader>ft", function()
    vim.cmd("botright split | terminal")
end, { desc = "Open terminal" })

vim.keymap.set("n", "<leader>l", "<cmd>Lazy<cr>", { desc = "Lazy" })

-- Copy filepath to the clipboard
vim.keymap.set("n", "<leader>fy", function()
    local filePath = vim.fn.expand("%:~")
    vim.fn.setreg("+", filePath)
    print("File path copied to clipboard: " .. filePath)
end, { desc = "Copy file path to clipboard" })

-- restart
vim.keymap.set("n", "<leader>re", "<cmd>restart<cr>", {
    desc = "Restart Neovim (:restart)",
})
