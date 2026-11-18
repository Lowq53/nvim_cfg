-- tests/run_all.lua
local ok_settings, test_settings = pcall(require, "tests.test_settings")
if ok_settings then
	test_settings.run()
else
	print("Failed to load test_settings: " .. tostring(test_settings))
	os.exit(1)
end

local ok_platform, test_platform = pcall(require, "tests.test_platform")
if ok_platform then
	test_platform.run()
else
	print("Failed to load test_platform: " .. tostring(test_platform))
	os.exit(1)
end

print("==================================")
print("ALL AUTOMATED TESTS PASSED (100%)")
print("==================================")
vim.cmd("qa!")
