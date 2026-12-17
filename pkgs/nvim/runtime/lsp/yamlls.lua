if vim.fn.executable("yaml-language-server") ~= 1 then
  return {}
end

---@type vim.lsp.Config
return {
  cmd = function(dispatchers)
    return vim.lsp.rpc.start({ "yaml-language-server", "--stdio" }, dispatchers)
  end,
  filetypes = { "yaml" },
  settings = {
    redhat = {
      telemetry = { enabled = false },
    },
  },
}
