-- Test runner. Adapters trimmed to Go + Java (the reference also had Dart/Zig).
vim.pack.add({
  { src = "https://github.com/nvim-neotest/neotest" },
  { src = "https://github.com/nvim-neotest/nvim-nio" },
  { src = "https://github.com/nvim-lua/plenary.nvim" },
  { src = "https://github.com/antoinemadec/FixCursorHold.nvim" },
  { src = "https://github.com/fredrikaverpil/neotest-golang" },
  { src = "https://github.com/leoluz/nvim-dap-go" },
  { src = "https://github.com/rcasia/neotest-java" },
  { src = "https://github.com/mfussenegger/nvim-jdtls" },
  { src = "https://github.com/theHamsta/nvim-dap-virtual-text" },
})

require("neotest").setup({
  adapters = {
    require("neotest-golang")({ recursive_run = true }),
    ["neotest-java"] = {},
  },
})

vim.keymap.set("n", "<leader>tr", function()
  require("neotest").run.run()
end, { desc = "Run nearest test" })
vim.keymap.set("n", "<leader>tb", function()
  require("neotest").run.run({ strategy = "dap" })
end, { desc = "Debug nearest test" })
vim.keymap.set("n", "<leader>ts", function()
  require("neotest").run.stop()
end, { desc = "Stop test" })
vim.keymap.set("n", "<leader>to", function()
  require("neotest").output.open()
end, { desc = "Test output" })
vim.keymap.set("n", "<leader>tO", function()
  require("neotest").output.open({ enter = true })
end, { desc = "Test output (enter)" })
vim.keymap.set("n", "<leader>tv", function()
  require("neotest").summary.toggle()
end, { desc = "Test summary" })
vim.keymap.set("n", "<leader>tp", function()
  require("neotest").run.run(vim.fn.expand("%"))
end, { desc = "Run file tests" })

-- Go testify-suite helper: prompts for a Test method and runs Suite/<Test>.
local function get_suite_name(file_path)
  for _, line in ipairs(vim.fn.readfile(file_path)) do
    local suite_match = line:match("^type%s+([%w_]+)Suite%s+struct")
    if suite_match then
      return suite_match
    end
  end
  return nil
end

vim.keymap.set("n", "<leader>tt", function()
  local file_path = vim.fn.expand("%:p")
  local package = vim.fn.fnamemodify(file_path, ":h"):gsub("^%./", "")
  local test_name = vim.fn.input("Enter test method name (e.g., Testxxxx): ")
  if not test_name or test_name == "" then
    vim.notify("Test name cannot be empty.", vim.log.levels.ERROR)
    return
  end
  local suite_name = get_suite_name(file_path)
  if not suite_name then
    vim.notify("Cannot detect suite name in file.", vim.log.levels.ERROR)
    return
  end
  vim.cmd("!go test -run " .. suite_name .. "Suite/" .. test_name .. " -v " .. package)
end, { desc = "Run specific testify test" })
