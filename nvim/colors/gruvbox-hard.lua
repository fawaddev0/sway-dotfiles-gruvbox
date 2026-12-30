vim.cmd("highlight clear")
vim.g.colors_name = "gruvbox-hard"
local p = {
  bg = "#1d2021", base = "#282828", panel = "#3c3836", line = "#504945",
  dim = "#928374", muted = "#a89984", fg = "#ebdbb2", cream = "#fbf1c7",
  red = "#fb4934", green = "#b8bb26", gold = "#fabd2f", blue = "#83a598",
  purple = "#d3869b", aqua = "#8ec07c", orange = "#fe8019",
}
local function paint(names, fg, bg, style)
  local spec = style or {}
  spec.fg, spec.bg = p[fg], p[bg]
  for name in names:gmatch("%S+") do
    vim.api.nvim_set_hl(0, name, spec)
  end
end
paint("Normal NormalNC SignColumn EndOfBuffer", "fg", "bg")
paint("NormalFloat Pmenu StatusLineNC", "fg", "base")
paint("FloatBorder", "aqua", "base")
paint("CursorLine ColorColumn", nil, "base")
paint("Visual", nil, "line")
paint("CursorLineNr", "gold", "base", { bold = true })
paint("LineNr NonText Whitespace", "line")
paint("WinSeparator", "panel")
paint("StatusLine TabLine", "cream", "panel")
paint("Search PmenuSel ModeBadge TabLineSel", "bg", "gold", { bold = true })
paint("IncSearch CurSearch", "bg", "orange")
paint("Comment", "dim", nil, { italic = true })
paint("Identifier Directory DiagnosticInfo @variable.builtin", "blue")
paint("Function Title @function.call", "green", nil, { bold = true })
paint("String Character DiffAdd", "green")
paint("Type StorageClass Structure DiagnosticWarn", "gold")
paint("PreProc Special DiagnosticHint DiffChange", "aqua")
paint("Number Boolean Constant Float", "purple")
paint("Statement Keyword Conditional Repeat Exception DiagnosticError ErrorMsg DiffDelete", "red")
paint("Operator Delimiter @variable", "fg")
paint("Todo", "bg", "aqua", { bold = true })
paint("Error", "bg", "red")
paint("MatchParen", "orange", "panel", { bold = true })
