local M = {}

function M.is_light()
    if vim.fn.has("mac") ~= 1 then
        return false
    end
    local style = vim.fn.system("defaults read -g AppleInterfaceStyle 2>/dev/null")
    return not style:find("Dark")
end

-- Re-read the system appearance while Neovim stays open.
function M.watch()
    if M._watching then
        return
    end
    M._watching = true
    M._light = M.is_light()

    local uv = vim.uv or vim.loop
    local timer = uv.new_timer()
    timer:start(1000, 1000, function()
        vim.system({ "defaults", "read", "-g", "AppleInterfaceStyle" }, { text = true }, function(obj)
            local light = obj.code ~= 0 or not (obj.stdout or ""):find("Dark")
            if light == M._light then
                return
            end
            M._light = light
            vim.schedule(function()
                vim.api.nvim_exec_autocmds("User", { pattern = "AppearanceChanged", modeline = false })
            end)
        end)
    end)
end

return M
