-- ~/.dotfiles/nvim_cfg/nvim_stable/init.lua
-- Czysty, modularny i deterministyczny start Neovima

-- 1. Ustawienia podstawowe (opcje, kodowanie, mapleader)
require("config.settings")

-- 2. Autokomendy globalne
require("config.autocmd")

-- 3. Główne skróty klawiszowe (przed pluginami)
require("keymaps")

-- 4. Moduły narzędziowe
require("utils").setup()

-- 5. Manager wtyczek (lazy.nvim)
require("config.lazy")

-- 6. Integracja UI (motyw, przezroczystość, podświetlenia)
require("config.ui").setup()

-- 7. Konfiguracja zależna od systemu (Windows/PowerShell)
local platform = require("utils.platform")
platform.if_windows(function()
  pcall(require, "config.pwsh")
end)

-- 8. Opcjonalna lokalna konfiguracja użytkownika (jeśli istnieje lua/config/local.lua)
pcall(require, "config.local")
