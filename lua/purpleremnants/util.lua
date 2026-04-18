-- purpleremnants.nvim — color utilities

local M = {}

local function hex_to_rgb(hex)
  hex = hex:lower():gsub("^#", "")
  return tonumber(hex:sub(1, 2), 16),
         tonumber(hex:sub(3, 4), 16),
         tonumber(hex:sub(5, 6), 16)
end

-- Mix two hex colors. t=1 returns `a`, t=0 returns `b`.
function M.blend(a, b, t)
  local ar, ag, ab = hex_to_rgb(a)
  local br, bg, bb = hex_to_rgb(b)
  local r  = math.floor(ar * t + br * (1 - t) + 0.5)
  local g  = math.floor(ag * t + bg * (1 - t) + 0.5)
  local bv = math.floor(ab * t + bb * (1 - t) + 0.5)
  return string.format("#%02x%02x%02x", r, g, bv)
end

-- Push a color toward black. amount: 0 = no change, 1 = pure black.
function M.darken(color, amount)
  return M.blend(color, "#000000", 1 - amount)
end

-- Push a color toward white. amount: 0 = no change, 1 = pure white.
function M.lighten(color, amount)
  return M.blend(color, "#ffffff", 1 - amount)
end

-- Blend `color` over `bg` at `alpha` opacity (0 = invisible, 1 = opaque).
function M.tint(color, bg, alpha)
  return M.blend(color, bg, alpha)
end

-- Compute all derived palette colors from the seed colors.
-- Called after on_colors() so user base-color changes propagate automatically.
-- Palette files may still set any key explicitly to override the computed value.
function M.resolve(c)
  local dark = c.dark ~= false

  -- Backgrounds
  if dark then
    c.bg_sidebar = c.bg_sidebar or M.blend(c.bg, "#ffffff", 0.97)
    c.bg_float   = c.bg_float   or M.blend(c.bg, "#000000", 0.88)
  else
    c.bg_sidebar = c.bg_sidebar or M.blend(c.bg, "#000000", 0.97)
    c.bg_float   = c.bg_float   or M.blend(c.bg, "#ffffff", 0.92)
  end
  c.bg_cursor = c.bg_cursor or M.tint(c.purple, c.bg, 0.12)
  c.bg_select = c.bg_select or M.tint(c.purple, c.bg, 0.20)
  c.border    = c.border    or M.tint(c.purple, c.bg, 0.25)

  -- Foreground variants
  c.fg_muted  = c.fg_muted  or M.blend(c.fg, c.bg, 0.65)
  c.fg_subtle = c.fg_subtle or M.blend(c.fg, c.bg, 0.40)
  c.fg_dark   = c.fg_dark   or M.blend(c.fg, c.bg, 0.18)

  -- Git (aliases of UI colors)
  c.git_add    = c.git_add    or c.green
  c.git_change = c.git_change or c.yellow
  c.git_delete = c.git_delete or c.red

  -- Diff backgrounds
  c.diff_add_bg    = c.diff_add_bg    or M.tint(c.green,  c.bg, 0.12)
  c.diff_change_bg = c.diff_change_bg or M.tint(c.yellow, c.bg, 0.10)
  c.diff_delete_bg = c.diff_delete_bg or M.tint(c.red,    c.bg, 0.12)
  c.diff_text_bg   = c.diff_text_bg   or M.tint(c.purple, c.bg, 0.15)

  -- Diagnostic backgrounds
  c.diag_error_bg = c.diag_error_bg or M.tint(c.red,    c.bg, 0.15)
  c.diag_warn_bg  = c.diag_warn_bg  or M.tint(c.yellow, c.bg, 0.12)
  c.diag_info_bg  = c.diag_info_bg  or M.tint(c.blue,   c.bg, 0.12)
  c.diag_hint_bg  = c.diag_hint_bg  or M.tint(c.purple, c.bg, 0.12)

  -- Bright terminal colors
  if dark then
    c.red_bright   = c.red_bright   or M.lighten(c.red,   0.25)
    c.green_bright = c.green_bright or M.lighten(c.green, 0.25)
    c.blue_bright  = c.blue_bright  or M.lighten(c.blue,  0.25)
  else
    c.red_bright   = c.red_bright   or M.darken(c.red,   0.25)
    c.green_bright = c.green_bright or M.darken(c.green, 0.25)
    c.blue_bright  = c.blue_bright  or M.darken(c.blue,  0.25)
  end
end

return M
