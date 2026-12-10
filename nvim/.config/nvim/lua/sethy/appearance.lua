local M = {}

function M.is_light()
    if vim.fn.has("mac") ~= 1 then
        return false
    end
    local style = vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null")
    return not style:find("Dark")
end

return M
