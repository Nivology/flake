local cmd = "zizmor"

if vim.fn.executable(cmd) ~= 1 then
  return {}
end

---@type vim.lsp.Config
return {
  cmd = { cmd, "--lsp" },
  filetypes = { "yaml" },
  root_dir = function(bufnr, on_dir)
    local bufname = vim.api.nvim_buf_get_name(bufnr)
    local parent = vim.fs.dirname(bufname)
    if
      vim.endswith(parent, "/.github/workflows")
      or vim.endswith(parent, "/.forgejo/workflows")
      or vim.endswith(parent, "/.gitea/workflows")
      or (vim.endswith(bufname, "/.github/dependabot.yml") or vim.endswith(bufname, "/.github/dependabot.yaml"))
      or (vim.endswith(bufname, "action.yml") or vim.endswith(bufname, "action.yaml"))
    then
      local root = vim.fs.root(bufnr, {
        ".github/zizmor.yml",
        ".github/zizmor.yaml",
        "zizmor.yml",
        "zizmor.yaml",
        ".github/",
        ".git",
      })
      on_dir(root or parent)
    end
  end,
  init_options = {},
  capabilities = {
    workspace = {
      didChangeWorkspaceFolders = { dynamicRegistration = true },
    },
  },
}
