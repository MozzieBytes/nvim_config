local language_servers = {
  "lua_ls",
  "gopls",
  "nil_ls",
  "tofu_ls",
}

for _, lsp in ipairs(language_servers) do
  vim.lsp.enable(lsp)
end
