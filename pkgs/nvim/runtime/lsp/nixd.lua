local cmd = "nixd"

if vim.fn.executable("nil") == 1 or vim.fn.executable(cmd) ~= 1 then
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
