
-- statulsine
-- Plugin-free status line in the vague colors

local function set_colors()
  local modes = {
    Normal = "#7e98e8",
    Insert = "#f3be7c",
    Visual = "#bb9dbd",
    Replace = "#7fa563",
    Command = "#cdcdcd",
  }
  for name, color in pairs(modes) do
    vim.api.nvim_set_hl(0, "Vague" .. name, { fg = "#141415", bg = color, bold = true })
  end
  vim.api.nvim_set_hl(0, "VagueInfo", { fg = "#aeaed1", bg = "#252530" })
  local diag = { Error = "#d8647e", Warn = "#f3be7c", Info = "#aeaed1", Hint = "#7e98e8" }
  for name, color in pairs(diag) do
    vim.api.nvim_set_hl(0, "VagueDiag" .. name, { fg = color, bg = "#1c1c24" })
  end
end

local modes = {
  n = { " N..", "Normal" },
  i = { " I..", "Insert" },
  v = { " V..", "Visual" },
  V = { " V-L..", "Visual" },
  ["\22"] = { "V-BLOCK", "Visual" }, -- Ctrl-V
  s = { " S..", "Visual" },
  R = { " R..", "Replace" },
  c = { " C..", "Command" },
  t = { " T..", "Insert" },
}

-- counts for the current buffer; levels with none are hidden
local function diagnostics()
  local out = ""
  for _, d in ipairs({ { "ERROR", "Error", "E" }, { "WARN", "Warn", "W" },
                       { "INFO", "Info", "I" }, { "HINT", "Hint", "H" } }) do
    local n = #vim.diagnostic.get(0, { severity = vim.diagnostic.severity[d[1]] })
    if n > 0 then
      out = out .. "%#VagueDiag" .. d[2] .. "#" .. d[3] .. ":" .. n .. " "
    end
  end
  return out
end

function _G.vague_statusline()
  -- inactive windows: just the file name
  if vim.api.nvim_get_current_win() ~= tonumber(vim.g.actual_curwin) then
    return " %f %m%r"
  end
  local mode = vim.fn.mode()
  local name, color = unpack(modes[mode] or { mode, "Normal" })
  return table.concat({
    "%#Vague", color, "# ", name, " ",
    "%#StatusLine# %f %m%r%=",
    diagnostics(),
    "%#StatusLine#",
    "%{&filetype} ",
    "%#VagueInfo# %{empty(&fileencoding)?&encoding:&fileencoding} ",
    "%#Vague", color, "#  %p%%   %l:%c ",
  })
end

set_colors()

local group = vim.api.nvim_create_augroup("vague_statusline", { clear = true })
-- changing colorscheme clears highlights, so set them again
vim.api.nvim_create_autocmd("ColorScheme", { group = group, callback = set_colors })
vim.api.nvim_create_autocmd("CmdlineEnter", {
  group = group,
  callback = function() vim.cmd.redrawstatus() end,
})

vim.api.nvim_create_autocmd("DiagnosticChanged", {
  group = group,
  -- scheduled, so it is safe even when diagnostics change mid-update
  callback = vim.schedule_wrap(function() vim.cmd("redrawstatus!") end),
})
