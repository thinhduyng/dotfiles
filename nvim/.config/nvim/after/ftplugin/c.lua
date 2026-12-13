-- Google C/C++ Style indentation (2-space indent, half-indented access
-- specifiers, unindented namespaces, 4-space continuation after '(').
vim.opt_local.expandtab = true
vim.opt_local.shiftwidth = 2
vim.opt_local.tabstop = 2
vim.opt_local.softtabstop = 2
vim.opt_local.cindent = true
vim.opt_local.cinoptions = "g1,h1,N-s,E-s,l1,t0,(0,W2s,m1"

-- Switch between header (.h/.hpp) and source (.c/.cpp) via clangd.
vim.keymap.set("n", "<leader>ch", function()
  if vim.fn.exists(":LspClangdSwitchSourceHeader") == 2 then
    vim.cmd("LspClangdSwitchSourceHeader")
    return
  end
  local client = vim.lsp.get_clients({ bufnr = 0, name = "clangd" })[1]
  if not client then
    vim.notify("clangd is not attached to this buffer", vim.log.levels.WARN)
    return
  end
  local params = vim.lsp.util.make_text_document_params(0)
  client:request("textDocument/switchSourceHeader", params, function(err, result)
    if err then
      vim.notify("clangd switchSourceHeader failed: " .. tostring(err), vim.log.levels.ERROR)
      return
    end
    if not result or result == "" then
      vim.notify("Corresponding header/source file not found", vim.log.levels.INFO)
      return
    end
    vim.cmd.edit(vim.uri_to_fname(result))
  end, 0)
end, { buffer = true, desc = "Switch Header/Source" })
