-- ~/.dotfiles/nvim_cfg/nvim_stable/lua/plugins/dbee.lua  (zakładam lazy.nvim, nvim >= 0.10)
local function sqlite_conns(dirs)
  local out, seen = {}, {}
  for _, dir in ipairs(dirs) do
    for _, f in ipairs(vim.fn.glob(vim.fn.expand(dir) .. "/**/*.db", false, true)) do
      f = f:gsub("\\", "/")
      if not seen[f] then
        seen[f] = true
        out[#out + 1] = {
          id   = f,
          name = vim.fn.fnamemodify(f, ":h:t") .. "/" .. vim.fn.fnamemodify(f, ":t"),
          type = "sqlite",
          url  = f,
        }
      end
    end
  end
  return out
end


return {
  "kndndrj/nvim-dbee",
  dependencies = { "MunifTanjim/nui.nvim" },
  cmd = { "Dbee" },
  keys = {
    { "<leader>db", function() require("dbee").toggle() end, desc = "Dbee toggle" },
  },
  build = function()
    -- jak "curl" zawiedzie na Windows: require("dbee").install("go") (wymaga Go)
    require("dbee").install()
  end,
 config = function()
    require("dbee").setup({
      sources = {
        require("dbee.sources").MemorySource:new(sqlite_conns({
          "/home/lowq53/.gemini/antigravity-cli/conversations/",
          --"~/brain",
          --"~/conversation",
        })),
      },
    })
  end,}

--[[ JAK UŻYWAĆ
1. <leader>db albo :Dbee  -> otwiera 4 okna: drawer (drzewo), editor, wyniki, call log.
2. Drawer (lewe okno):
   j/k   - ruch po drzewie
   o     - rozwiń/zwiń węzeł (połączenie -> schematy -> tabele)
   <CR>  - akcja: na połączeniu = wybierz je jako aktywne, na tabeli = podgląd/SELECT
   cw    - zmień nazwę/edytuj, dd - usuń (notatka/połączenie)
3. Editor: wpisz SQL, np.  SELECT * FROM tabela LIMIT 50;
   BB    - uruchom zapytanie pod kursorem (w visual: zaznaczenie)
4. Wyniki: ]  / [  - następna/poprzednia strona; Ctrl-w + hjkl - przełączanie okien.
5. Eksport wyniku (w Lua / :lua):
   require("dbee").store("csv",  "file", { extra_arg = "out.csv" })
   require("dbee").store("json", "file", { extra_arg = "out.json" })
   require("dbee").store("table","yank", { from = 0, to = 10 })
6. :checkhealth dbee  - diagnostyka, gdy binarka się nie zbuduje.
]]
