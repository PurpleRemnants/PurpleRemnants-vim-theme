return function(hi, c, _opts)
  hi(0, "FlashBackdrop",   { fg = c.fg_subtle })
  hi(0, "FlashMatch",      { fg = c.bg,  bg = c.blue,   bold = true })
  hi(0, "FlashCurrent",    { fg = c.bg,  bg = c.yellow, bold = true })
  hi(0, "FlashLabel",      { fg = c.bg,  bg = c.purple, bold = true })
  hi(0, "FlashPrompt",     { fg = c.fg,  bg = c.bg_float })
  hi(0, "FlashPromptIcon", { fg = c.purple })
end
