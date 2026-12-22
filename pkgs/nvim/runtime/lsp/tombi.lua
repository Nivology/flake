local cmd = "tombi"

if vim.fn.executable(cmd) ~= 1 then
  return {}
end

local root_markers = {
  ".tombi.toml",
  "tombi.toml",
  "pyproject.toml",
}

---@type vim.lsp.Config
return {
  cmd = { cmd, "lsp" },
  filetypes = { "toml" },
  root_markers = root_markers,
}
