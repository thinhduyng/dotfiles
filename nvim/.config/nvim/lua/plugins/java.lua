-- nvim-jdtls only needs to be on the runtimepath; the actual server is started
-- per Java buffer from ftplugin/java.lua (which reads the mason-installed jdtls).
vim.pack.add({
  { src = "https://github.com/mfussenegger/nvim-jdtls" },
})
