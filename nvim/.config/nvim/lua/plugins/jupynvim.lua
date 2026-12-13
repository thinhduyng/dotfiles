-- Native Jupyter notebooks. Keep the Lua plugin and backend on matching releases.
vim.api.nvim_create_autocmd("PackChanged", {
  group = vim.api.nvim_create_augroup("jupynvim_install", { clear = true }),
  callback = function(ev)
    local data = ev.data
    if data.spec.name == "jupynvim" and (data.kind == "install" or data.kind == "update") then
      dofile(data.path .. "/lua/jupynvim/install.lua").run({ dir = data.path })
    end
  end,
})

vim.pack.add({
  { src = "https://github.com/sheng-tse/jupynvim", version = vim.version.range("*") },
})

require("jupynvim").setup({
  log_level = "info",
  image_renderer = "placeholder",
})
