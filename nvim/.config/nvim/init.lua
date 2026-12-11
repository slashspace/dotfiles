-- Remote plugins are unused. These silence the optional provider warnings.
vim.g.loaded_python3_provider = 0
vim.g.loaded_node_provider = 0
vim.g.loaded_ruby_provider = 0
vim.g.loaded_perl_provider = 0

-- Proxy for plugin and LSP installs when a local proxy is listening.
pcall(function()
  local channel = vim.fn.sockconnect("tcp", "127.0.0.1:7890")
  if channel == 0 then
    return
  end
  vim.fn.chanclose(channel)
  vim.env.http_proxy = "http://127.0.0.1:7890"
  vim.env.https_proxy = "http://127.0.0.1:7890"
end)

-- Nightly UI. Stable Neovim simply skips this.
pcall(function()
  require("vim._core.ui2").enable({
    enable = true,
    msg = {
      target = "cmd",
      pager = { height = 1 },
      msg = { height = 0.5, timeout = 4500 },
      dialog = { height = 0.5 },
      cmd = { height = 0.5 },
    },
  })
end)

require("sethy.core")
require("sethy.lazy")

if vim.g.vscode then
  require("config.vscode_keymaps")
else
  require("current-theme")
end
