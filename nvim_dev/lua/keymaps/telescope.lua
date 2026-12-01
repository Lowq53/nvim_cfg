--  local search_dirs = {


   local dirs = 
        --vim.fn.has("win32") == 1 and "C:/code_data" or vim.fn.expand("~/code_data"),
vim.fn.has("win32") == 1 and {
    "C:/code_data/",
    "C:/dev/",
    "C:/dev_opus/",
} or {
    vim.fn.expand("~/code_data/"),
    vim.fn.expand("~/.dotfiles"),
        vim.fn.getcwd(),
        vim.fn.expand("~/.dotfiles"),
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
            unpack(dirs),
        },
    })
end, { desc = "[F]ind in [M]ultiple" })
