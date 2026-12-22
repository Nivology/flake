local cmd = "nil"

if vim.fn.executable(cmd) ~= 1 then
  return {}
end

local root_markers = {
  "flake.nix",
  "default.nix",
  "shell.nix",
}

---@type vim.lsp.Config
return {
  cmd = { cmd },
  filetypes = { "nix" },
  root_markers = root_markers,
}
