local cmd = "lua-language-server"

if vim.fn.executable(cmd) ~= 1 then
  return {}
end

local root_markers = {
  ".luarc.json",
  ".luarc.jsonc",
  ".luacheckrc",
  ".stylua.toml",
}

---@type vim.lsp.Config
return {
  cmd = { cmd },
  filetypes = { "lua" },
  root_markers = root_markers,
}
