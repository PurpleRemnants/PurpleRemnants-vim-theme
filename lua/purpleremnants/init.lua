-- purpleremnants.nvim — entry point
-- M.setup(opts) configures options.
-- M.load(variant) applies the named palette + all highlight groups.

local M = {}

local VARIANTS = { "default", "dawn", "dusk", "ember" }

-- Expose setup() so users can call require("purpleremnants").setup({...})
function M.setup(opts)
  require("purpleremnants.config").setup(opts)
end

function M.load(variant)
  variant = variant or "default"

  local ok, palette = pcall(require, "purpleremnants.palettes." .. variant)
  if not ok then
    vim.notify(
      ("purpleremnants: unknown variant '%s'. Available: %s")
        :format(variant, table.concat(VARIANTS, ", ")),
      vim.log.levels.ERROR
    )
    return
  end

  -- Deepcopy so mutations never affect the require() cache.
  local c = vim.deepcopy(palette)

  local opts = require("purpleremnants.config").get()
  local U    = require("purpleremnants.util")

  -- Let the user mutate base colors first, then resolve derived colors
  -- so changes to e.g. c.red propagate into diff/diag backgrounds.
  opts.on_colors(c)
  U.resolve(c)

  -- Apply transparent mode: strip background from the color table so every
  -- highlight that reads c.bg / c.bg_* gets nil and falls back to NONE.
  if opts.transparent then
    c.bg         = nil
    c.bg_sidebar = nil
    c.bg_float   = nil
    c.bg_cursor  = nil
  end

  vim.cmd("highlight clear")
  if vim.fn.exists("syntax_on") == 1 then
    vim.cmd("syntax reset")
  end
  vim.o.background = (c.dark == false) and "light" or "dark"
  vim.g.colors_name = (variant == "default") and "purpleremnants"
                                             or  "purpleremnants-" .. variant

  local hi = vim.api.nvim_set_hl
  require("purpleremnants.highlights.editor").apply(hi, c, opts)
  require("purpleremnants.highlights.syntax").apply(hi, c, opts)
  require("purpleremnants.highlights.lsp").apply(hi, c, opts)
  require("purpleremnants.highlights.plugins").apply(hi, c, opts)

  -- Convenience wrapper passed to on_highlights so users don't need to
  -- write vim.api.nvim_set_hl(0, ...) by hand.
  local function set(name, val)
    hi(0, name, val)
  end
  opts.on_highlights(set, c)

  -- Terminal colors (used by :terminal)
  vim.g.terminal_color_0  = c.bg_sidebar   -- black
  vim.g.terminal_color_1  = c.red          -- red
  vim.g.terminal_color_2  = c.green        -- green
  vim.g.terminal_color_3  = c.yellow       -- yellow
  vim.g.terminal_color_4  = c.blue         -- blue
  vim.g.terminal_color_5  = c.purple       -- magenta
  vim.g.terminal_color_6  = c.cyan_bright  -- cyan
  vim.g.terminal_color_7  = c.fg_muted     -- white
  vim.g.terminal_color_8  = c.fg_dark      -- bright black
  vim.g.terminal_color_9  = c.red_bright   -- bright red
  vim.g.terminal_color_10 = c.green_bright -- bright green
  vim.g.terminal_color_11 = c.number       -- bright yellow
  vim.g.terminal_color_12 = c.blue_bright  -- bright blue
  vim.g.terminal_color_13 = c.keyword      -- bright magenta
  vim.g.terminal_color_14 = c.cyan_bright  -- bright cyan
  vim.g.terminal_color_15 = c.fg           -- bright white
end

return M
