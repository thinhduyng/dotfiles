vim.pack.add({
  { src = "https://github.com/mfussenegger/nvim-dap" },
  { src = "https://github.com/rcarriga/nvim-dap-ui" },
  { src = "https://github.com/nvim-neotest/nvim-nio" },
  { src = "https://github.com/leoluz/nvim-dap-go" },
})

local dap, dapui = require("dap"), require("dapui")
require("dap-go").setup()
dapui.setup()

-- C/C++ debugger via codelldb (install with :MasonInstall codelldb)
dap.adapters.codelldb = function(cb)
  local mason_bin = vim.fn.stdpath("data") .. "/mason/bin/codelldb"
  local cmd = vim.fn.executable(mason_bin) == 1 and mason_bin or "codelldb"
  cb({
    type = "server",
    port = "${port}",
    executable = {
      command = cmd,
      args = { "--port", "${port}" },
    },
  })
end

dap.configurations.cpp = {
  {
    name = "Launch executable",
    type = "codelldb",
    request = "launch",
    program = function()
      return vim.fn.input("Path to executable: ", vim.fn.getcwd() .. "/", "file")
    end,
    cwd = "${workspaceFolder}",
    stopOnEntry = false,
  },
  {
    name = "Attach to process",
    type = "codelldb",
    request = "attach",
    pid = require("dap.utils").pick_process,
    cwd = "${workspaceFolder}",
  },
}
dap.configurations.c = dap.configurations.cpp

dap.listeners.before.attach.dapui_config = function()
  dapui.open()
end
dap.listeners.before.launch.dapui_config = function()
  dapui.open()
end
dap.listeners.before.event_terminated.dapui_config = function()
  dapui.close()
end
dap.listeners.before.event_exited.dapui_config = function()
  dapui.close()
end

vim.keymap.set("n", "<leader>dt", dap.toggle_breakpoint, { desc = "Toggle Breakpoint" })
vim.keymap.set("n", "<leader>dc", dap.continue, { desc = "Continue" })

-- Install debuggers:
--   Go (delve):     brew install delve  /  go install github.com/go-delve/delve/cmd/dlv@latest
--   C/C++ (lldb):   :MasonInstall codelldb
