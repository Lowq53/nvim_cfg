-- Własna komenda zamiast :Telescope git_bcommits (komunikat zamiast błędu)
local function git_bcommits_safe()
  local dir = vim.fn.expand("%:p:h")
  if dir == "" then dir = vim.fn.getcwd() end

  vim.fn.system({ "git", "-C", dir, "rev-parse", "--is-inside-work-tree" })
  if vim.v.shell_error ~= 0 then
    vim.notify("To nie jest repozytorium git: " .. dir, vim.log.levels.WARN)
    return
  end

  require("telescope.builtin").git_bcommits({ use_file_path = true })
end

vim.api.nvim_create_user_command("GitBCommits", git_bcommits_safe, {})
vim.keymap.set("n", "<leader>gb", git_bcommits_safe, { desc = "Git buffer commits" })

-- Użycie: :GitBCommits  (albo <leader>gb)
-- Sprawdza repo względem katalogu otwartego pliku, nie cwd.
-- Dla bare repo (dotfiles) git -C nie zadziała - daj znać, jak to masz ustawione.

local multi_dirs = vim.fn.has("win32") == 1 and {
	"C:/code_data/",
	"C:/dev/",
	"C:/dev_opus/",
} or {
	vim.fn.expand("~/code_data/"),
	vim.fn.expand("~/.dotfiles"),
	vim.fn.getcwd(),
	vim.fn.expand("~/dev"),
	vim.fn.expand("~/dev_opus"),
	vim.fn.expand("~/opus_data"),
}

vim.keymap.set("n", "<leader>fm", function()
	local builtin = require("telescope.builtin")

	builtin.find_files({
		find_command = {
			"rg",
			"--files",
			"--hidden",
			"--no-ignore",
			"--glob",
			"!**/.git/*",
			unpack(multi_dirs),
		},
	})
end, { desc = "[F]ind in [M]ultiple" })
