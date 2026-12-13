-- LSP: mason (server installer) + mason-lspconfig (bridge) + nvim-lspconfig
-- (ships the per-server default configs consumed by vim.lsp.enable).
--
-- mason/mason-lspconfig are pinned to their 1.x line because 2.0 changed the
-- `ensure_installed` / auto-install API this config relies on.
vim.pack.add({
  { src = "https://github.com/mason-org/mason.nvim", version = "v1.11.0" },
  { src = "https://github.com/mason-org/mason-lspconfig.nvim", version = "v1.32.0" },
  { src = "https://github.com/neovim/nvim-lspconfig" },
})

require("mason").setup()
require("mason-lspconfig").setup({
  automatic_installation = true,
  ensure_installed = {
    "lua_ls",
    "gopls",
    "ts_ls",
    "eslint",
    "bashls",
    "pyright",
    "rust_analyzer",
    "clangd",
    "jdtls", -- installed for nvim-jdtls (configured in ftplugin/java.lua)
  },
})

-- Completion capabilities from nvim-cmp, applied to every server.
local capabilities = require("cmp_nvim_lsp").default_capabilities()
vim.lsp.config("*", { capabilities = capabilities })

vim.lsp.config("lua_ls", {
  settings = {
    Lua = {
      diagnostics = { globals = { "vim" } },
      workspace = {
        library = vim.api.nvim_get_runtime_file("", true),
        checkThirdParty = false,
      },
      telemetry = { enable = false },
    },
  },
})

vim.lsp.config("clangd", {
  cmd = {
    "clangd",
    "--background-index",
    "--clang-tidy",
    "--header-insertion=iwyu",
    "--completion-style=detailed",
    "--fallback-style=Google",
  },
})

-- jdtls is intentionally not enabled here — nvim-jdtls starts it per-buffer
-- from ftplugin/java.lua.
vim.lsp.enable({
  "lua_ls",
  "gopls",
  "ts_ls",
  "eslint",
  "bashls",
  "pyright",
  "rust_analyzer",
  "clangd",
})

-- LSP keymaps
vim.keymap.set("n", "K", vim.lsp.buf.hover, { desc = "Hover" })
vim.keymap.set("n", "gi", vim.lsp.buf.implementation, { desc = "Implementation" })
vim.keymap.set("n", "gd", vim.lsp.buf.definition, { desc = "Definition" })
vim.keymap.set("n", "gD", vim.lsp.buf.declaration, { desc = "Declaration" })
vim.keymap.set("n", "gr", vim.lsp.buf.references, { desc = "References" })
vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, { desc = "Rename" })
vim.keymap.set({ "n", "v" }, "<leader>ca", vim.lsp.buf.code_action, { desc = "Code Action" })

-- List symbols in the current file, scoped by filetype.
vim.keymap.set("n", "<leader>fm", function()
  local symbols_map = {
    python = "function",
    javascript = "function",
    typescript = "function",
    java = "class",
    lua = "function",
    go = { "method", "struct", "interface" },
    c = { "function", "struct" },
    cpp = { "function", "method", "struct", "class" },
  }
  local symbols = symbols_map[vim.bo.filetype] or "function"
  require("fzf-lua").lsp_document_symbols({ symbols = symbols })
end, { desc = "Document Symbols" })
