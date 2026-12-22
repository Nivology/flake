local cmd = "nu"

if vim.fn.executable(cmd) ~= 1 then
  return {}
end

---@type vim.lsp.Config
return {
  cmd = { cmd, "--lsp" },
  filetypes = { "nu" },
  root_dir = function(bufnr, on_dir)
    on_dir(vim.fs.root(bufnr, { ".git" }) or vim.fs.dirname(vim.api.nvim_buf_get_name(bufnr)))
  end,
}
