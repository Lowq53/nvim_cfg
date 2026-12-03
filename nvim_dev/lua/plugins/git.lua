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
		keys = {
			{ ".dv", "<cmd>DiffviewOpen<cr>", desc = "Diff view open" },
			{ ".dc", "<cmd>DiffviewClose<cr>", desc = "Diff view close" },
		},
	},

	{
		"NeogitOrg/neogit",
		dependencies = {
			"sindrets/diffview.nvim",
			"nvim-lua/plenary.nvim",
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
		cmd = {
			"Git",
			"G",
			"Gdiffsplit",
			"Gvdiffsplit",
			"Gread",
			"Gwrite",
			"Gedit",
			"Gsplit",
			"Gvsplit",
			"Gtabedit",
			"Gclog",
			"Gllog",
			"Ggrep",
			"Glgrep",
			"GMove",
			"GDelete",
			"GRename",
			"GBrowse",
		},
		keys = {
			{ "<leader>gn", function() if pcall(vim.cmd, "cnext") then vim.cmd("only") vim.cmd("Gvdiffsplit !^") end end, desc = "Git: Następny commit pliku + diff vs rodzic",
			},
			{ "<leader>gp", function() if pcall(vim.cmd, "cprev") then vim.cmd("only") vim.cmd("Gvdiffsplit !^") end end, desc = "Git: Poprzedni commit pliku + diff vs rodzic",
			},
			{ "<space>gn", function() if pcall(vim.cmd, "cnext") then vim.cmd("only") vim.cmd("Gvdiffsplit !^") end end, desc = "Git: Następny commit pliku + diff vs rodzic (spacja)",
			},
			{ "<space>gp", function() if pcall(vim.cmd, "cprev") then vim.cmd("only") vim.cmd("Gvdiffsplit !^") end end, desc = "Git: Poprzedni commit pliku + diff vs rodzic (spacja)",
			},

    { "<leader>gl", "<cmd>vert Git log --oneline -n 50<CR>",        desc = "Log oneline (repo)" },
    { "<leader>gg", "<cmd>vert Git log --oneline --graph --all<CR>", desc = "Log oneline graph" },
    { "<leader>gf", "<cmd>vert Git log --oneline -- %<CR>",          desc = "Log oneline (ten plik)" },
    { "<leader>gs", "<cmd>vert Git<CR>",                             desc = "Status" },
  },
	},
}
