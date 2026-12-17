if vim.fn.executable("nu") ~= 1 then
  return {}
end

---@type vim.lsp.Config
return {
  cmd = { "nu", "--lsp" },
  filetypes = { "nu" },
}
