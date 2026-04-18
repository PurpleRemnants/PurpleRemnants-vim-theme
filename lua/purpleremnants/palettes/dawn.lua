-- purpleremnants.nvim — dawn palette
-- Morning lavender: the only light theme — immediately distinct from all dark variants.
-- Deep rich purples on pale lavender — like purple ink on rice paper.

return {
  dark = false,

  bg = "#eeecf8",   -- main background (pale lavender)
  fg = "#160c28",   -- base text (near-black deep purple ink)

  -- Syntax
  keyword     = "#4808a8",   -- deep rich indigo-purple
  func        = "#6020c8",   -- vivid violet
  string      = "#2e6820",   -- deep forest green — film contrast
  number      = "#804810",   -- deep amber — film grain
  type        = "#7010a8",   -- deep purple
  variable    = "#3838a8",   -- indigo-violet
  operator    = "#5828b0",   -- deep violet
  constant    = "#7a3808",   -- deep amber-brown
  comment     = "#8878b8",   -- medium lavender-grey — faded ink
  punctuation = "#6050a0",   -- muted indigo

  -- UI
  red    = "#a01830",
  yellow = "#804808",
  green  = "#286020",
  blue   = "#1838b0",
  purple = "#4808a8",

  -- Terminal cyan (no computable base)
  cyan_bright = "#1878a8",
}
