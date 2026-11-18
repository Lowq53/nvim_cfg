-- lua/keymaps/terminal.lua — Zarządzanie wbudowanym terminalem Neovim
local platform = require("utils.platform")

-- Otwieranie domyślnej powłoki systemowej
vim.keymap.set("n", "<leader>tt", function()
	vim.cmd("vsplit")
	vim.cmd("term " .. platform.shell)
	vim.schedule(function()
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes([[<C-\><C-n><C-w>=]], true, false, true), "n", false)
	end)
end, { desc = "Terminal: Default system shell (vsplit)" })

-- PowerShell (tylko Windows lub gdy pwsh jest zainstalowany)
vim.keymap.set("n", "<leader>tp", function()
	local cmd = (vim.fn.executable("pwsh") == 1 and "pwsh")
		or (vim.fn.executable("powershell") == 1 and "powershell")
		or platform.shell
	vim.cmd("vsplit")
	vim.cmd("term " .. cmd)
	vim.schedule(function()
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes([[<C-\><C-n><C-w>=]], true, false, true), "n", false)
	end)
end, { desc = "Terminal: PowerShell/pwsh" })

-- Git Bash / MSYS2 (Windows) lub fallback do bash
vim.keymap.set("n", "<leader>tg", function()
	local msys_bash = "C:/msys64/usr/bin/bash.exe"
	local git_bash = "C:/Program Files/Git/bin/bash.exe"
	local cmd = (platform.is_windows and platform.exists(msys_bash) and msys_bash)
		or (platform.is_windows and platform.exists(git_bash) and git_bash)
		or (vim.fn.executable("bash") == 1 and "bash")
		or platform.shell
	vim.cmd("vsplit")
	vim.cmd("term " .. cmd)
	vim.schedule(function()
		vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes([[<C-\><C-n><cmd>wincmd =<CR>]], true, false, true), "n", false)
	end)
end, { desc = "Terminal: Git Bash / MSYS2 / Bash" })

-- Cygwin (Windows) lub fallback
vim.keymap.set("n", "<leader>tc", function()
	local cyg_bash = "C:/cygwin64/bin/bash.exe"
	local cmd = (platform.is_windows and platform.exists(cyg_bash) and cyg_bash)
		or (vim.fn.executable("bash") == 1 and "bash")
		or platform.shell
	vim.cmd("vsplit")
	vim.cmd("term " .. cmd)
end, { desc = "Terminal: Cygwin / Bash" })

-- Linux ZSH Terminal
vim.keymap.set("n", "<leader>tz", function()
	local cmd = vim.fn.executable("zsh") == 1 and "zsh" or platform.shell
	vim.cmd("vsplit")
	vim.cmd("term " .. cmd)
end, { desc = "Terminal: ZSH" })

-- Linux BASH Terminal
vim.keymap.set("n", "<leader>tb", function()
	local cmd = vim.fn.executable("bash") == 1 and "bash" or platform.shell
	vim.cmd("vsplit")
	vim.cmd("term " .. cmd)
end, { desc = "Terminal: Bash" })

-- Automatyczne wyrównanie i formatowanie okna terminala
vim.api.nvim_create_autocmd("TermOpen", {
	pattern = "*",
	callback = function()
		vim.opt_local.number = false
		vim.opt_local.relativenumber = false
		vim.opt_local.signcolumn = "no"
		vim.cmd("wincmd =")
		vim.cmd("startinsert")
	end,
})

-- ESC do wyjścia z trybu terminala
vim.keymap.set("t", "<Esc>", "<C-\\><C-n>", { noremap = true, silent = true, desc = "Exit terminal mode" })
