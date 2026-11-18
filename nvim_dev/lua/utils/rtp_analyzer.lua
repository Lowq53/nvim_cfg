-- lua/utils/rtp_analyzer.lua
-- Uniwersalne narzędzie do audytu i optymalizacji runtimepath (&rtp) oraz czasu startu
local M = {}

---Analizuje bieżące runtimepath (&rtp)
---@return table
function M.analyze_rtp()
	local rtp = vim.opt.rtp:get()
	local config_dir = vim.fn.stdpath("config")
	local data_dir = vim.fn.stdpath("data")

	local stats = {
		total = #rtp,
		config = {},
		plugins = {},
		system = {},
		missing = {},
		duplicates = {},
	}

	local seen = {}

	for _, path in ipairs(rtp) do
		if seen[path] then
			table.insert(stats.duplicates, path)
		else
			seen[path] = true
		end

		local exists = vim.fn.isdirectory(path) == 1

		if not exists then
			table.insert(stats.missing, path)
		elseif path:find(config_dir, 1, true) then
			table.insert(stats.config, path)
		elseif path:find(data_dir, 1, true) or path:find("lazy", 1, true) then
			table.insert(stats.plugins, path)
		else
			table.insert(stats.system, path)
		end
	end

	return stats
end

---Wyświetla sformatowany raport audytu RTP
function M.report()
	local stats = M.analyze_rtp()

	local lines = {
		"═══════════════════════════════════════════════════════════════",
		"              📊 RUNTIMEPATH (RTP) AUDIT REPORT                ",
		"═══════════════════════════════════════════════════════════════",
		string.format(" Łączna liczba wpisów w &rtp : %d", stats.total),
		string.format("  - Pliki konfiguracyjne    : %d", #stats.config),
		string.format("  - Pakiety wtyczek (Lazy)   : %d", #stats.plugins),
		string.format("  - Ścieżki systemowe/runtime: %d", #stats.system),
		string.format("  - Ścieżki nieistniejące    : %d", #stats.missing),
		string.format("  - Duplikaty               : %d", #stats.duplicates),
		"───────────────────────────────────────────────────────────────",
	}

	if #stats.missing > 0 then
		table.insert(lines, "⚠️  NIEISTNIEJĄCE KATALOGI W RTP (spowalniają resolve):")
		for _, p in ipairs(stats.missing) do
			table.insert(lines, "   ❌ " .. p)
		end
		table.insert(lines, "───────────────────────────────────────────────────────────────")
	end

	if #stats.duplicates > 0 then
		table.insert(lines, "⚠️  DUPLIKATY W RTP:")
		for _, p in ipairs(stats.duplicates) do
			table.insert(lines, "   🔁 " .. p)
		end
		table.insert(lines, "───────────────────────────────────────────────────────────────")
	end

	table.insert(lines, "💡 WSKAZÓWKI OPTYMALIZACYJNE DLA STARTUP:")
	table.insert(lines, "  1. Uruchom ':Lazy profile' aby zobaczyć czas ładowania wtyczek.")
	table.insert(lines, "  2. Ogranicz 'lazy = false' tylko do motywu, lualine i plenary.")
	table.insert(lines, "  3. Wtyczki z komendami ładuj przez 'cmd = ...', a ze skrótami przez 'keys = ...'.")
	table.insert(lines, "  4. Zmierz pełny start: nvim --startuptime /tmp/start.log +qa")
	table.insert(lines, "═══════════════════════════════════════════════════════════════")

	-- Otwórz w buforze pływającym lub nowym oknie
	local buf = vim.api.nvim_create_buf(false, true)
	vim.api.nvim_buf_set_lines(buf, 0, -1, false, lines)
	vim.bo[buf].modifiable = false
	vim.bo[buf].buftype = "nofile"
	vim.bo[buf].filetype = "markdown"

	local width = math.min(100, vim.o.columns - 4)
	local height = math.min(#lines + 2, vim.o.lines - 4)
	local row = math.floor((vim.o.lines - height) / 2)
	local col = math.floor((vim.o.columns - width) / 2)

	local win = vim.api.nvim_open_win(buf, true, {
		relative = "editor",
		row = row,
		col = col,
		width = width,
		height = height,
		style = "minimal",
		border = "rounded",
		title = " RTP Audit ",
		title_pos = "center",
	})

	vim.keymap.set("n", "q", function()
		if vim.api.nvim_win_is_valid(win) then
			vim.api.nvim_win_close(win, true)
		end
	end, { buffer = buf, nowait = true })
end

function M.setup()
	vim.api.nvim_create_user_command("RtpAudit", function()
		M.report()
	end, { desc = "Przeprowadź audyt runtimepath i optymalizacji" })
end

return M
