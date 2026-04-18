-- purpleremnants.nvim — ember palette
-- Crimson fire: dark reddish-purple background — warmest of all dark themes.
-- Vivid purple syntax + blazing orange-red fire accent. Unmistakably different.

return {
  dark = true,

  bg = "#1a0810",   -- main background (dark crimson-purple)
  fg = "#f0c8e0",   -- base text (warm pink-lavender — fire-lit)

  -- Syntax
  keyword     = "#ff4820",   -- blazing fire orange-red — unmistakable
  func        = "#d040e0",   -- vivid purple
  string      = "#b0b840",   -- warm olive-yellow — film warmth
  number      = "#ff8820",   -- bright fire amber
  type        = "#e030b8",   -- vivid magenta-purple
  variable    = "#c070d8",   -- bright purple
  operator    = "#c050d8",   -- vivid purple
  constant    = "#ffc040",   -- bright golden fire
  comment     = "#784060",   -- dark rose-purple shadow
  punctuation = "#a858a8",   -- muted purple

  -- UI
  red    = "#e02838",
  yellow = "#e08018",
  green  = "#78a828",
  blue   = "#4858d0",
  purple = "#d040e0",

  -- Terminal cyan (no computable base)
  cyan_bright = "#60c0b0",
}
