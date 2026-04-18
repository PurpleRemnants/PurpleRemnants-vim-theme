return function(hi, c, _opts)
  hi(0, "TreesitterContext",            { bg = c.bg_cursor })
  hi(0, "TreesitterContextBottom",      { underline = true, sp = c.border })
  hi(0, "TreesitterContextSeparator",   { fg = c.border })
  hi(0, "TreesitterContextLineNumber",  { fg = c.purple, bg = c.bg_cursor })
end
