local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
local is_fresh_install = false

-- Mechanizm Auto-Bootstrap lazy.nvim
if not (vim.uv or vim.loop).fs_stat(lazypath) then
	is_fresh_install = true
	local lazyrepo = "https://github.com/folke/lazy.nvim.git"
	local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
	if vim.v.shell_error ~= 0 then
		vim.api.nvim_echo({
			{ "Failed to clone lazy.nvim:\n", "ErrorMsg" },
			{ out, "WarningMsg" },
			{ "\nPress any key to exit..." },
		}, true, {})
		vim.fn.getchar()
		os.exit(1)
	end
end

vim.opt.rtp:prepend(lazypath)

-- Setup lazy.nvim
require("lazy").setup({
	spec = {
		{ import = "plugins" },
	},
	rocks = {
		enabled = false,
	},
	change_detection = {
		enabled = false,
		notify = false,
	},
	install = { colorscheme = { "habamax" } },
	checker = { enabled = true, notify = false },
	ui = {
		show_startup = false,
	},
})

-- Otwórz Lazy po świeżej instalacji
vim.api.nvim_create_autocmd("VimEnter", {
	callback = function()
		if is_fresh_install then
			require("lazy").show()
		end
	end,
})

-- Esc/Ctrl-C do zamykania okna lazy
vim.api.nvim_create_autocmd("FileType", {
	pattern = "lazy",
	callback = function(event)
		vim.keymap.set("n", "<Esc>", function()
			vim.api.nvim_win_close(0, false)
		end, { buffer = event.buf, nowait = true, silent = true })

		vim.keymap.set("n", "<C-c>", function()
			vim.api.nvim_win_close(0, false)
		end, { buffer = event.buf, nowait = true, silent = true })
	end,
})
