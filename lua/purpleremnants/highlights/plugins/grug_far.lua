return function(hi, c, _opts)
  hi(0, "GrugFarResultsLineNo",      { fg = c.fg_subtle })
  hi(0, "GrugFarResultsMatch",       { fg = c.bg,        bg = c.yellow, bold = true })
  hi(0, "GrugFarResultsMatchAdded",  { fg = c.bg,        bg = c.green })
  hi(0, "GrugFarResultsMatchRemoved",{ fg = c.bg,        bg = c.red })
  hi(0, "GrugFarResultsPath",        { fg = c.func,      bold = true })
  hi(0, "GrugFarInputLabel",         { fg = c.purple,    bold = true })
  hi(0, "GrugFarInputPlaceholder",   { fg = c.fg_subtle, italic = true })
end
