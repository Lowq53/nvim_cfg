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
