return function(hi, c, _opts)
  hi(0, "lualine_a_normal", { fg = c.bg,       bg = c.operator, bold = true })
  hi(0, "lualine_b_normal", { fg = c.fg,       bg = c.bg_cursor })
  hi(0, "lualine_c_normal", { fg = c.fg_muted, bg = c.bg_cursor })
end
