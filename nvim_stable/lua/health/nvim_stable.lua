-- lua/nvim_stable/health.lua — Health check dla konfiguracji nvim_stable
local M = {}

function M.check()
	vim.health.start("nvim_stable configuration health")

	local platform = require("utils.platform")

	-- 1. Informacje o platformie
	vim.health.info(string.format("Platform OS: %s (is_windows=%s, is_linux=%s)", platform.os_name, tostring(platform.is_windows), tostring(platform.is_linux)))
	vim.health.info("Code directory: " .. platform.code_dir)
	vim.health.info("Config directory: " .. platform.config_dir)

	-- 2. Sprawdzenie kluczowych narzędzi CLI
	local tools = {
		{ name = "git", required = true },
		{ name = "rg", required = true, desc = "ripgrep (dla Telescope / search)" },
		{ name = "fd", required = false, desc = "fd-find (szybkie szukanie plików)" },
		{ name = "node", required = false, desc = "NodeJS (dla niektórych LSP)" },
		{ name = "python3", required = false, desc = "Python 3" },
		{ name = "stylua", required = false, desc = "Formatowanie Lua" },
		{ name = "shfmt", required = false, desc = "Formatowanie skryptów shell" },
	}

	for _, tool in ipairs(tools) do
		if vim.fn.executable(tool.name) == 1 then
			vim.health.ok(string.format("Tool '%s' found", tool.name))
		elseif tool.required then
			vim.health.error(string.format("Required tool '%s' NOT found! %s", tool.name, tool.desc or ""))
		else
			vim.health.warn(string.format("Optional tool '%s' not found (%s)", tool.name, tool.desc or ""))
		end
	end

	-- 3. Weryfikacja braku hardcoded Windows paths na Linuksie
	if platform.is_linux then
		local grep_res = vim.fn.system("grep -rn 'C:/\\|E:/' " .. vim.fn.fnameescape(platform.config_dir .. "/lua/") .. " 2>/dev/null | grep -v 'platform.lua'")
		if grep_res ~= "" then
			vim.health.warn("Found possible hardcoded Windows paths in configuration files:\n" .. grep_res)
		else
			vim.health.ok("No hardcoded Windows drive letters found in active lua config")
		end
	end
end

return M
