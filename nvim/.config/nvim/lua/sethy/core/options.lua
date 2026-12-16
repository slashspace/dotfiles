vim.g.netrw_banner = 0

vim.opt.termguicolors = true
vim.opt.nu = true
vim.opt.relativenumber = true

-- indentation
vim.opt.tabstop = 4
vim.opt.softtabstop = 4
vim.opt.shiftwidth = 4
vim.opt.expandtab = true
vim.opt.smartindent = false
vim.opt.wrap = false

-- backup and undo
vim.opt.swapfile = false
vim.opt.backup = false
vim.opt.undodir = vim.fn.stdpath("data") .. "/undodir"
vim.opt.undofile = true

-- search
vim.opt.inccommand = "split"

-- UI
vim.opt.scrolloff = 8
vim.opt.signcolumn = "yes"

-- folding
vim.o.foldenable = true
vim.o.foldmethod = "manual"
vim.o.foldlevel = 99
vim.o.foldcolumn = "0"

-- window splits
vim.opt.splitright = true
vim.opt.splitbelow = true

-- Tabline shows the filename only. Neovim's default shortens every directory.
function _G.SetyTabline()
    local parts = {}
    for i = 1, vim.fn.tabpagenr("$") do
        local buf = vim.fn.tabpagebuflist(i)[vim.fn.tabpagewinnr(i)]
        local path = vim.api.nvim_buf_get_name(buf)
        local name = path == "" and "[No Name]" or vim.fn.fnamemodify(path, ":t")
        name = name:gsub("%%", "%%%%")
        local hl = i == vim.fn.tabpagenr() and "%#TabLineSel#" or "%#TabLine#"
        local modified = vim.bo[buf].modified and "+" or ""
        parts[#parts + 1] = "%" .. i .. "T" .. hl .. " " .. i .. " " .. name .. modified .. " "
    end
    parts[#parts + 1] = "%#TabLineFill#%T"
    return table.concat(parts)
end
vim.o.tabline = "%!v:lua.SetyTabline()"

-- Winbar, Linkarzu's layout: the modified flag, the buffer count, then the
-- filename, with the directory on the right. The statusline below no longer
-- repeats the name. Colors are WinBar1-3 in plugins/colorscheme.lua.
local function shorten_path(path)
    -- Keep the root and the last six directories. A deep project does not fit.
    -- The root is taken off first: left in, "~" would count as a directory.
    local root = path:match("^~/?") or "/"
    path = path:sub(#root + 1)
    local parts = {}
    for part in path:gmatch("[^/]+") do
        parts[#parts + 1] = part
    end
    if #parts > 6 then
        return "../" .. table.concat(parts, "/", #parts - 5)
    end
    return root .. table.concat(parts, "/")
end

function _G.SetyWinbar()
    -- Floats, the dashboard, terminals and unnamed buffers are not a file being edited.
    if vim.api.nvim_win_get_config(0).relative ~= "" or vim.bo.buftype ~= "" or vim.fn.expand("%") == "" then
        vim.wo.winbar = ""
        return
    end
    -- A lone % would start a winbar format item.
    local name = vim.fn.expand("%:t"):gsub("%%", "%%%%")
    local dir = vim.fn.fnamemodify(vim.fn.expand("%:p:h"), ":~"):gsub("%%", "%%%%")
    vim.wo.winbar = "%#WinBar1#%m %#WinBar3#" .. name .. "%*%=%#WinBar1#" .. shorten_path(dir)
end

vim.api.nvim_create_autocmd({ "WinEnter", "BufEnter" }, {
    desc = "Update the winbar",
    callback = _G.SetyWinbar,
})

-- misc
-- Insert is a blinking bar. Normal and visual stay a steady block.
vim.opt.guicursor = "n-v-c-sm:block,i-ci-ve:ver25-blinkwait700-blinkon400-blinkoff250,r-cr-o:hor20"
vim.opt.isfname:append("@-@")
vim.opt.updatetime = 250
vim.opt.colorcolumn = "0"
vim.opt.clipboard:append("unnamedplus")
vim.opt.mouse = "a"

-- Hightlight yanking
vim.api.nvim_create_autocmd("TextYankPost", {
    desc = "Highlight when yanking (copying) text",
    callback = function()
        vim.hl.on_yank()
    end,
})
