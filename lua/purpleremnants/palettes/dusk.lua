-- purpleremnants.nvim — dusk palette
-- Electric midnight: near-black COLD indigo, neon violet accents.
-- Distinctly colder and darker than default — blue-indigo, not warm brown-purple.

return {
  dark = true,

  bg = "#080618",   -- main background (near-black cold indigo)
  fg = "#d8c8ff",   -- base text (cool lavender-white with purple cast)

  -- Syntax
  keyword     = "#c040ff",   -- neon bright violet — electric purple
  func        = "#8030f0",   -- vivid deep violet
  string      = "#4888b0",   -- steel blue — cool film tone
  number      = "#d880ff",   -- bright light purple — starlight
  type        = "#f030c0",   -- neon magenta-purple
  variable    = "#a060f0",   -- bright violet
  operator    = "#7848d8",   -- medium violet
  constant    = "#c0a0ff",   -- pale electric violet
  comment     = "#484068",   -- deep indigo shadow
  punctuation = "#8060c8",   -- muted violet

  -- UI
  red    = "#e04868",
  yellow = "#c09020",
  green  = "#50c070",
  blue   = "#4858e8",
  purple = "#c040ff",

  -- Terminal cyan (no computable base)
  cyan_bright = "#50c8e8",
}
