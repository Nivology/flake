local cmd = "just-lsp"

if vim.fn.executable(cmd) ~= 1 then
  return {}
end

---@type vim.lsp.Config
return {
  cmd = { cmd },
  filetypes = { "just" },
}
