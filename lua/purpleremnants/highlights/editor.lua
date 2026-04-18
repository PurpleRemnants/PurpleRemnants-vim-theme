-- purpleremnants.nvim — editor highlights
-- Base UI: windows, cursor, search, statusline, diff, spell, messages.

local M = {}

function M.apply(hi, c, _opts)
  -- Base
  hi(0, "Normal",           { fg = c.fg,       bg = c.bg })
  hi(0, "NormalFloat",      { fg = c.fg,       bg = c.bg_float })
  hi(0, "NormalNC",         { fg = c.fg_muted, bg = c.bg })
  hi(0, "ColorColumn",      { bg = c.bg_cursor })
  hi(0, "Conceal",          { fg = c.fg_dark })
  hi(0, "CursorColumn",     { bg = c.bg_cursor })
  hi(0, "CursorLine",       { bg = c.bg_cursor })
  hi(0, "CursorLineNr",     { fg = c.purple,   bold = true })
  hi(0, "LineNr",           { fg = c.fg_dark })
  hi(0, "SignColumn",       { fg = c.fg_dark,  bg = c.bg })
  hi(0, "EndOfBuffer",      { fg = c.bg_select })
  hi(0, "Folded",           { fg = c.fg_muted, bg = c.bg_sidebar })
  hi(0, "FoldColumn",       { fg = c.fg_dark,  bg = c.bg })
  hi(0, "MatchParen",       { fg = c.yellow,   bold = true })
  hi(0, "NonText",          { fg = c.bg_select })
  hi(0, "SpecialKey",       { fg = c.fg_dark })

  -- Popup menu
  hi(0, "Pmenu",            { fg = c.fg,       bg = c.bg_float })
  hi(0, "PmenuSel",         { fg = c.fg,       bg = c.bg_select, bold = true })
  hi(0, "PmenuSbar",        { bg = c.bg_sidebar })
  hi(0, "PmenuThumb",       { bg = c.border })
  hi(0, "PmenuKind",        { fg = c.type,     bg = c.bg_float })
  hi(0, "PmenuKindSel",     { fg = c.type,     bg = c.bg_select })
  hi(0, "PmenuExtra",       { fg = c.fg_subtle, bg = c.bg_float })
  hi(0, "PmenuExtraSel",    { fg = c.fg_subtle, bg = c.bg_select })

  -- Search / substitute
  hi(0, "Search",           { fg = c.bg,       bg = c.yellow })
  hi(0, "IncSearch",        { fg = c.bg,       bg = c.keyword })
  hi(0, "CurSearch",        { fg = c.bg,       bg = c.yellow })
  hi(0, "Substitute",       { fg = c.bg,       bg = c.red })

  -- Statusline / tabline
  hi(0, "StatusLine",       { fg = c.fg_muted, bg = c.bg_cursor })
  hi(0, "StatusLineNC",     { fg = c.fg_dark,  bg = c.bg_cursor })
  hi(0, "TabLine",          { fg = c.fg_muted, bg = c.bg_sidebar })
  hi(0, "TabLineFill",      { bg = c.bg_sidebar })
  hi(0, "TabLineSel",       { fg = c.fg,       bg = c.bg_cursor, bold = true })

  -- Winbar
  hi(0, "WinBar",           { fg = c.fg_muted, bg = c.bg })
  hi(0, "WinBarNC",         { fg = c.fg_dark,  bg = c.bg })

  -- Misc chrome
  hi(0, "Title",            { fg = c.purple,   bold = true })
  hi(0, "Visual",           { bg = c.bg_select })
  hi(0, "VisualNOS",        { bg = c.bg_select })
  hi(0, "WildMenu",         { fg = c.fg,       bg = c.bg_select })
  hi(0, "WinSeparator",     { fg = c.border })
  hi(0, "FloatBorder",      { fg = c.border,   bg = c.bg_float })
  hi(0, "FloatTitle",       { fg = c.purple,   bg = c.bg_float, bold = true })
  hi(0, "QuickFixLine",     { bg = c.bg_select })
  hi(0, "Directory",        { fg = c.blue,     bold = true })

  -- Messages
  hi(0, "ErrorMsg",         { fg = c.red })
  hi(0, "WarningMsg",       { fg = c.yellow })
  hi(0, "MoreMsg",          { fg = c.green })
  hi(0, "ModeMsg",          { fg = c.fg,       bold = true })
  hi(0, "Question",         { fg = c.green })

  -- Diff
  hi(0, "DiffAdd",          { fg = c.git_add,    bg = c.diff_add_bg })
  hi(0, "DiffChange",       { fg = c.git_change, bg = c.diff_change_bg })
  hi(0, "DiffDelete",       { fg = c.git_delete, bg = c.diff_delete_bg })
  hi(0, "DiffText",         { fg = c.fg,         bg = c.diff_text_bg })

  -- Spell
  hi(0, "SpellBad",         { undercurl = true, sp = c.red })
  hi(0, "SpellCap",         { undercurl = true, sp = c.yellow })
  hi(0, "SpellLocal",       { undercurl = true, sp = c.blue })
  hi(0, "SpellRare",        { undercurl = true, sp = c.purple })
end

return M
