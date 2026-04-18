-- purpleremnants.nvim — default palette
-- Classic Ghibli purple: warm purple background with a lavender-tinted fg.
-- Purple dominates everything — string/number as warm film-grain contrast.

return {
  dark = true,

  bg = "#1d1428",   -- main background (warm deep purple)
  fg = "#dcc8f0",   -- base text (soft lavender white)

  -- Syntax
  keyword     = "#cc77ff",   -- vivid lavender-purple
  func        = "#a055e0",   -- medium violet
  string      = "#a8c070",   -- golden green — sunlit film leaves
  number      = "#e8b870",   -- warm gold — film grain
  type        = "#d060b8",   -- rose-purple
  variable    = "#b888e0",   -- light violet
  operator    = "#a868d8",   -- purple
  constant    = "#d8c0f0",   -- pale lavender
  comment     = "#705888",   -- muted purple — aged ink
  punctuation = "#9878c8",   -- muted violet

  -- UI
  red    = "#d06070",
  yellow = "#e0c060",
  green  = "#90c870",
  blue   = "#7098d0",
  purple = "#cc77ff",

  -- Terminal cyan (no computable base)
  cyan_bright = "#88d0c0",
}
