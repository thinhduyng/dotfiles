-- Started for every Java buffer. Uses the mason-installed jdtls (see the
-- "jdtls" entry in lua/plugins/lsp.lua's mason ensure_installed).
local home = os.getenv("HOME")
local workspace_path = home .. "/.local/share/nvim/jdtls-workspace/"
local project_name = vim.fn.fnamemodify(vim.fn.getcwd(), ":p:h:t")
local workspace_dir = workspace_path .. project_name

local status, jdtls = pcall(require, "jdtls")
if not status then
  return
end

local extendedClientCapabilities = jdtls.extendedClientCapabilities

local os_config = "config_linux"
if vim.fn.has("mac") == 1 then
  os_config = "config_mac"
elseif vim.fn.has("win32") == 1 then
  os_config = "config_win"
end

local mason_jdtls = home .. "/.local/share/nvim/mason/packages/jdtls"

local config = {
  cmd = {
    "java",
    "-Declipse.application=org.eclipse.jdt.ls.core.id1",
    "-Dosgi.bundles.defaultStartLevel=4",
    "-Declipse.product=org.eclipse.jdt.ls.core.product",
    "-Dlog.protocol=true",
    "-Dlog.level=ALL",
    "-Xmx1g",
    "--add-modules=ALL-SYSTEM",
    "--add-opens",
    "java.base/java.util=ALL-UNNAMED",
    "--add-opens",
    "java.base/java.lang=ALL-UNNAMED",
    "-javaagent:" .. mason_jdtls .. "/lombok.jar",
    "-jar",
    vim.fn.glob(mason_jdtls .. "/plugins/org.eclipse.equinox.launcher_*.jar"),
    "-configuration",
    mason_jdtls .. "/" .. os_config,
    "-data",
    workspace_dir,
  },
  root_dir = require("jdtls.setup").find_root({
    ".git",
    "mvnw",
    "gradlew",
    "pom.xml",
    "build.gradle",
    "settings.gradle",
  }),
  settings = {
    java = {
      signatureHelp = { enabled = true },
      extendedClientCapabilities = extendedClientCapabilities,
      maven = { downloadSources = true },
      referencesCodeLens = { enabled = true },
      references = { includeDecompiledSources = true },
      inlayHints = {
        parameterNames = { enabled = "all" }, -- literals | all | none
      },
      format = {
        enabled = true,
        settings = {
          url = "https://raw.githubusercontent.com/google/styleguide/gh-pages/eclipse-java-google-style.xml",
          profile = "GoogleStyle",
        },
      },
    },
  },
  init_options = {
    bundles = {},
  },
}

require("jdtls").start_or_attach(config)

vim.keymap.set("n", "<leader>co", function()
  require("jdtls").organize_imports()
end, { buffer = true, desc = "Organize Imports" })
vim.keymap.set("n", "<leader>crv", function()
  require("jdtls").extract_variable()
end, { buffer = true, desc = "Extract Variable" })
vim.keymap.set("v", "<leader>crv", function()
  require("jdtls").extract_variable(true)
end, { buffer = true, desc = "Extract Variable" })
vim.keymap.set("n", "<leader>crc", function()
  require("jdtls").extract_constant()
end, { buffer = true, desc = "Extract Constant" })
vim.keymap.set("v", "<leader>crc", function()
  require("jdtls").extract_constant(true)
end, { buffer = true, desc = "Extract Constant" })
vim.keymap.set("v", "<leader>crm", function()
  require("jdtls").extract_method(true)
end, { buffer = true, desc = "Extract Method" })
