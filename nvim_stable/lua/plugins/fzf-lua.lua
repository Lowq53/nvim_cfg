return {
  {
    "ibhagwan/fzf-lua",
    -- Poprawiona nazwa ikon
    dependencies = { "nvim-tree/nvim-web-devicons" },
    config = function()
      local fzf = require("fzf-lua")
      fzf.setup({
        -- Tutaj możesz dodać styl okna, np. 'telescope'
        winopts = {
          height = 0.85,
          width = 0.80,
          preview = { layout = 'vertical' }
        }
      })
    end,
    -- Skróty klawiszowe, żeby nie wpisać ręcznie require
    keys = {
      { "<leader>ff", "<cmd>FzfLua files<cr>", desc = "Fzf Files" },
      { "<leader>fg", "<cmd>FzfLua live_grep<cr>", desc = "Fzf Grep" },
      {
        "<leader>fm",
        function()
          local dirs = vim.fn.has("win32") == 1 and {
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

          local paths = table.concat(
            vim.tbl_map(vim.fn.shellescape, dirs),
            " "
          )

          require("fzf-lua").files({
            cmd = "rg --files --hidden --no-ignore --glob '!**/.git/*' " .. paths,
          })
        end,
        desc = "Fzf files in multiple directories",
      },
    },
  },
  }
