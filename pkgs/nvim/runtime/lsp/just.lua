if vim.fn.executable("just-lsp") ~= 1 then
  return {}
end

---@type vim.lsp.Config
return {
  cmd = { "just-lsp" },
  filetypes = { "just" },
}
