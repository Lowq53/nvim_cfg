return {
	{
		"lewis6991/gitsigns.nvim",
		event = { "BufReadPre", "BufNewFile" },
		opts = {
			signs = {
				add = { text = "+M" },
				change = { text = "~M" },
				delete = { text = "_" },
				topdelete = { text = "‾" },
				changedelete = { text = "~" },
			},
			current_line_blame = true,
			current_line_blame_opts = {
				delay = 300,
			},
		},
		config = function()
			require("gitsigns").setup()
		end,
	},

	{
		"sindrets/diffview.nvim",
		cmd = { "DiffviewOpen", "DiffviewFileHistory" },
		dependencies = { "nvim-lua/plenary.nvim" },
		opts = {},
	},

	{
		"NeogitOrg/neogit",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"sindrets/diffview.nvim",
			"nvim-telescope/telescope.nvim",
		},
		config = true,
		keys = {
			{ "<space>gs", "<cmd>Neogit<cr>", desc = "Neogit Status" },
			{ "<space>gc", "<cmd>Neogit commit<cr>", desc = "Neogit Commit" },
		},
	},

	{
		"tpope/vim-fugitive",
		cmd = { "Git", "G", "Gdiffsplit", "Gvdiffsplit" },
  keys = {
    { "<leader>gl", "<cmd>vert Git log --oneline -n 50<CR>",        desc = "Log oneline (repo)" },
    { "<leader>gg", "<cmd>vert Git log --oneline --graph --all<CR>", desc = "Log oneline graph" },
    { "<leader>gf", "<cmd>vert Git log --oneline -- %<CR>",          desc = "Log oneline (ten plik)" },
    { "<leader>gs", "<cmd>vert Git<CR>",                             desc = "Status" },
  },
	},
}
