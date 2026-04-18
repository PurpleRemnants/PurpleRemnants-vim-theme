-- purpleremnants.nvim — user configuration
-- setup() is optional. All options fall back to defaults when not called.

local M = {}

M.defaults = {
  -- Remove background colors so your terminal background shows through.
  transparent = false,

  -- Configure nvim-web-devicons icon glyphs automatically when the theme loads.
  -- Set to false if you want to manage devicons setup yourself.
  icons = true,

  -- Style attributes applied to syntax groups.
  styles = {
    comments  = { italic = true },
    keywords  = { italic = true },
    functions = { bold   = true },
    variables = {},
    types     = { italic = true },
  },

  -- Called with the color table before highlights are applied.
  -- Modify colors in-place: function(c) c.bg = "#000000" end
  on_colors = function(_colors) end,

  -- Called after all highlights are applied.
  -- function(set, c) set("Normal", { fg = c.fg, bg = c.bg }) end
  on_highlights = function(_set, _colors) end,
}

M.options = nil

function M.setup(opts)
  M.options = vim.tbl_deep_extend("force", {}, M.defaults, opts or {})
end

function M.get()
  return M.options or M.defaults
end

return M
