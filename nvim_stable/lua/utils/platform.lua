-- lua/utils/platform.lua
-- Cross-platform detection and path management for nvim_stable
-- Usage: local platform = require("utils.platform")
local M = {}

-- ============================================================
-- OS Detection
-- ============================================================
M.is_windows = vim.fn.has("win32") == 1 or vim.fn.has("win64") == 1
M.is_linux = vim.fn.has("unix") == 1 and not (vim.fn.has("mac") == 1)
M.is_mac = vim.fn.has("mac") == 1
M.os_name = M.is_windows and "windows" or (M.is_mac and "mac" or "linux")

-- ============================================================
-- Base Paths — platform-aware
-- Override in lua/config/local.lua via vim.env
-- ============================================================
if M.is_windows then
	M.code_dir = vim.env.CODE_DIR or "C:/code_data"
	M.tools_dir = vim.env.TOOLS_DIR or "E:/Tools"
	M.home = vim.env.USERPROFILE or ("C:/Users/" .. (vim.env.USERNAME or "user"))
	M.shell = vim.env.COMSPEC or "cmd.exe"
else
	M.code_dir = vim.env.CODE_DIR or vim.fn.expand("~/code_data")
	M.tools_dir = vim.env.TOOLS_DIR or vim.fn.expand("~/tools")
	M.home = vim.env.HOME or vim.fn.expand("~")
	M.shell = vim.env.SHELL or "/bin/bash"
end

M.dots_dir = vim.env.DOTS_DIR or vim.fn.expand("~/.dotfiles")
M.config_dir = vim.fn.stdpath("config")
M.data_dir = vim.fn.stdpath("data")
M.cache_dir = vim.fn.stdpath("cache")

-- ============================================================
-- Conditional helpers
-- ============================================================

---@param fn function
function M.if_windows(fn)
	if M.is_windows then
		fn()
	end
end

---@param fn function
function M.if_linux(fn)
	if M.is_linux then
		fn()
	end
end

---@param fn function
function M.if_mac(fn)
	if M.is_mac then
		fn()
	end
end

---@param win_val any
---@param unix_val any
---@return any
function M.pick(win_val, unix_val)
	return M.is_windows and win_val or unix_val
end

-- ============================================================
-- Path utilities
-- ============================================================

---Join path segments with forward slash
---@param ... string
---@return string
function M.join(...)
	return table.concat({ ... }, "/")
end

---Check if a path exists
---@param path string
---@return boolean
function M.exists(path)
	return vim.fn.isdirectory(path) == 1 or vim.fn.filereadable(path) == 1
end

return M
