-- tests/test_platform.lua
local M = {}

function M.run()
	print("--- Running platform tests ---")
	local platform = require("utils.platform")

	assert(type(platform.is_windows) == "boolean", "platform.is_windows must be boolean")
	assert(type(platform.is_linux) == "boolean", "platform.is_linux must be boolean")
	assert(not (platform.is_windows and platform.is_linux), "Cannot be both Windows and Linux")

	if platform.is_linux then
		assert(not platform.code_dir:match("^C:"), "code_dir should not start with C: on Linux")
		assert(not platform.tools_dir:match("^E:"), "tools_dir should not start with E: on Linux")
	end

	-- Test helper join
	local joined = platform.join("foo", "bar")
	assert(joined == "foo/bar", "Expected foo/bar, got: " .. tostring(joined))

	print("✓ All platform tests PASSED!")
end

return M
