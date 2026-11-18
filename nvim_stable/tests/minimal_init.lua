-- minimal_init.lua
local root = "/home/lowq53/.dotfiles/nvim_cfg/nvim_stable"
vim.opt.rtp:prepend(root)
vim.opt.rtp:prepend(root .. "/lua")
package.path = package.path .. ";" .. root .. "/?.lua;" .. root .. "/lua/?.lua;" .. root .. "/lua/?/init.lua"
vim.opt.swapfile = false
vim.opt.undofile = false
