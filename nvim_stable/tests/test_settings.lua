-- tests/test_settings.lua
local M = {}

function M.run()
	print("--- Running settings tests ---")
	require("config.settings")

	assert(vim.g.mapleader == "\\", "Expected mapleader to be '\\', got: " .. tostring(vim.g.mapleader))
	assert(vim.o.number == true, "Expected number to be true")
	assert(vim.o.relativenumber == true, "Expected relativenumber to be true")
	assert(vim.o.undofile == true, "Expected undofile to be true")
	assert(vim.o.swapfile == false, "Expected swapfile to be false")
	assert(vim.o.expandtab == true, "Expected expandtab to be true")

	print("✓ All settings tests PASSED!")
end

return M
