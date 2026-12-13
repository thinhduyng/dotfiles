-- Plugin loader.
--
-- Auto-requires every Lua module in lua/plugins/ (alphabetically, for a
-- deterministic order). Each of those files declares its plugin(s) with
-- vim.pack.add({...}) and configures them right there — one plugin per file.
--
-- A broken plugin file is reported but won't take down the rest of the config.

-- Run build steps when vim.pack installs or updates a plugin (the equivalent
-- of lazy.nvim's `build = ...`). Registered before any plugin is added so the
-- events during the loop below are caught.
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("pack_build", { clear = true }),
  callback = function(ev)
    local data = ev.data
    if data.kind ~= "install" and data.kind ~= "update" then
      return
    end
    local name = data.spec and data.spec.name
    -- nvim-treesitter (main branch) installs/updates its own parsers from
    -- lua/plugins/treesitter.lua via require("nvim-treesitter").install().
    if name == "LuaSnip" then
      -- optional jsregexp for advanced snippet transforms; non-fatal if `make` is missing
      pcall(vim.system, { "make", "install_jsregexp" }, { cwd = data.path })
    end
  end,
})

local dir = vim.fn.stdpath("config") .. "/lua/plugins"

local modules = {}
for name in vim.fs.dir(dir) do
  local mod = name:match("^(.*)%.lua$")
  if mod and mod ~= "init" then
    modules[#modules + 1] = mod
  end
end
table.sort(modules)

for _, mod in ipairs(modules) do
  local ok, err = pcall(require, "plugins." .. mod)
  if not ok then
    vim.notify(
      ("Failed to load plugins.%s:\n%s"):format(mod, err),
      vim.log.levels.ERROR
    )
  end
end
