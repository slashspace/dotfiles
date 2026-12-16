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

require("sethy.core")
require("sethy.lazy")
