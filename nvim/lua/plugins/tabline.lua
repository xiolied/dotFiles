local function set_colors()
	local hl = vim.api.nvim_set_hl
	hl(0, "VagueBufActive", { fg = "#cdcdcd", bg = "#252530", bold = true })
	hl(0, "VagueBuf", { fg = "#606079", bg = "#141415" })
	hl(0, "VagueBufFill", { bg = "#0d0d0e" })
end

local function file_name(buf)
	local path = vim.api.nvim_buf_get_name(buf)
	if path == "" then
		return "[No Name]"
	end
	return vim.fn.fnamemodify(path, ":t")
end

function _G.vague_buffer_click(buf, _, button)
	if button == "l" then
		vim.api.nvim_set_current_buf(buf)
	end
end

function _G.vague_bufferline()
	local bufs = vim.tbl_filter(function(b)
		return vim.bo[b].buflisted
	end, vim.api.nvim_list_bufs())

	-- count names, so two files called the same also show their folder
	local seen = {}
	for _, b in ipairs(bufs) do
		local name = file_name(b)
		seen[name] = (seen[name] or 0) + 1
	end

	local items, current = {}, 1
	for i, b in ipairs(bufs) do
		local name = file_name(b)
		if seen[name] > 1 and name ~= "[No Name]" then
			name = vim.fn.fnamemodify(vim.api.nvim_buf_get_name(b), ":p:h:t") .. "/" .. name
		end
		local label = " " .. name .. (vim.bo[b].modified and " +" or "") .. " "
		local active = b == vim.api.nvim_get_current_buf()
		if active then
			current = i
		end
		items[i] = {
			width = vim.fn.strdisplaywidth(label),
			text = "%"
				.. b
				.. "@v:lua.vague_buffer_click@"
				.. (active and "%#VagueBufActive#" or "%#VagueBuf#")
				.. label:gsub("%%", "%%%%")
				.. "%X",
		}
	end

	-- tab page numbers on the right, only when there is more than one
	local tabs, tabs_width = "", 0
	local count = vim.fn.tabpagenr("$")
	if count > 1 then
		for t = 1, count do
			local group = t == vim.fn.tabpagenr() and "%#VagueBufActive#" or "%#VagueBuf#"
			tabs = tabs .. "%" .. t .. "T" .. group .. " " .. t .. " "
			tabs_width = tabs_width + #tostring(t) + 2
		end
		tabs = tabs .. "%T"
	end

	-- if they don't all fit, keep the current buffer and its neighbours
	local first, last = current, current
	local room = vim.o.columns - tabs_width - 4
	local used = items[current] and items[current].width or 0
	while true do
		if items[last + 1] and used + items[last + 1].width <= room then
			last = last + 1
			used = used + items[last].width
		elseif items[first - 1] and used + items[first - 1].width <= room then
			first = first - 1
			used = used + items[first].width
		else
			break
		end
	end

	local out = first > 1 and "%#VagueBuf# <" or ""
	for i = first, last do
		if items[i] then
			out = out .. items[i].text
		end
	end
	if last < #items then
		out = out .. "%#VagueBuf# >"
	end
	return out .. "%#VagueBufFill#%=" .. tabs
end

set_colors()

local group = vim.api.nvim_create_augroup("vague_bufferline", { clear = true })
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_colors })
vim.api.nvim_create_autocmd("BufModifiedSet", {
	group = group,
	callback = vim.schedule_wrap(function()
		vim.cmd("redrawtabline")
	end),
})
