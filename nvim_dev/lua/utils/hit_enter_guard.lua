-- lua/utils/hit_enter_guard.lua
-- Moduł diagnostyczny wykrywający i logujący zdarzenia "Press ENTER to continue" (Hit-Enter Prompt)
local M = {}

local log_file = vim.fn.stdpath("cache") .. "/hit_enter_audit.log"

---@param text string
local function append_log(text)
	local time_str = os.date("%Y-%m-%d %H:%M:%S")
	local entry = string.format("[%s] %s\n", time_str, text)
	local f = io.open(log_file, "a")
	if f then
		f:write(entry)
		f:close()
	end
end

---Pobiera ostatnie komunikaty z bufora wiadomości Neovima
---@param count? number
---@return string[]
function M.get_recent_messages(count)
	count = count or 5
	local ok, out = pcall(vim.api.nvim_exec2, "messages", { output = true })
	if not ok or not out or not out.output then
		return {}
	end
	local lines = vim.split(out.output, "\n", { trimempty = true })
	local result = {}
	local start_idx = math.max(1, #lines - count + 1)
	for i = start_idx, #lines do
		table.insert(result, lines[i])
	end
	return result
end

function M.setup(opts)
	opts = opts or {}
	local auto_dismiss = opts.auto_dismiss or false

	-- Monitoruj przejście do trybu hit-enter (r / prompt)
	vim.api.nvim_create_autocmd("ModeChanged", {
		pattern = "*:r*",
		callback = function(event)
			local recent_msgs = M.get_recent_messages(4)
			local msg_summary = table.concat(recent_msgs, " | ")
			local trace = debug.traceback("", 2)

			local log_entry = string.format(
				"HIT-ENTER PROMPT TRIGGERED!\n" ..
				"  Active Buffer: %s (filetype=%s)\n" ..
				"  Recent Messages: %s\n" ..
				"  Trace: %s\n" ..
				"--------------------------------------------------",
				vim.api.nvim_buf_get_name(0),
				vim.bo.filetype,
				msg_summary ~= "" and msg_summary or "(no messages captured)",
				trace
			)

			append_log(log_entry)

			if auto_dismiss then
				-- Automatyczne ominięcie prompta po krótkim opóźnieniu
				vim.schedule(function()
					vim.api.nvim_feedkeys(vim.api.nvim_replace_termcodes("<CR>", true, false, true), "n", false)
				end)
			end
		end,
	})

	-- Komenda do podglądu logu hit-enter
	vim.api.nvim_create_user_command("HitEnterLog", function()
		if vim.fn.filereadable(log_file) == 1 then
			vim.cmd("tabnew " .. vim.fn.fnameescape(log_file))
		else
			vim.notify("Brak zarejestrowanych promptów 'Press ENTER' w: " .. log_file, vim.log.levels.INFO)
		end
	end, { desc = "Otwórz log zdarzeń Press ENTER to continue" })
end

return M
