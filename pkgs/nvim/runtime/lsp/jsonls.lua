local cmd = "vscode-json-language-server"

if vim.fn.executable(cmd) ~= 1 then
  return {}
end

---@type vim.lsp.Config
return {
  cmd = function(_, config)
    if (config or {}).root_dir then
      local local_cmd = vim.fs.joinpath(config.root_dir, "node_modules/.bin", cmd)
      if vim.fn.executable(local_cmd) == 1 then
        cmd = local_cmd
      end
    end
    return { cmd, "--stdio" }
  end,
  filetypes = { "json", "jsonc" },
  init_options = { provideFormatter = true },
}
