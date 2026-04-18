-- purpleremnants.nvim — plugin highlights loader
-- Each plugin has its own file. Add a new line here to register a new plugin.

local M = {}

local plugins = {
  "gitsigns",
  "telescope",
  "nvimtree",
  "neo_tree",
  "bufferline",
  "lualine",
  "indent_blankline",
  "cmp",
  "blink",
  "which_key",
  "notify",
  "lazy",
  "trouble",
  "dashboard",
  "noice",
  "flash",
  "render_markdown",
  "illuminate",
  "treesitter_context",
  "rainbow_delimiters",
  "dap",
  "neogit",
  "aerial",
  "navic",
  "lspsaga",
  "grug_far",
  "devicons",
}

function M.apply(hi, c, opts)
  for _, name in ipairs(plugins) do
    local mod = "purpleremnants.highlights.plugins." .. name
    local ok, result = pcall(require, mod)
    if ok then
      result(hi, c, opts)
    else
      vim.notify("purpleremnants: plugin highlights '" .. name .. "' failed: " .. tostring(result), vim.log.levels.WARN)
    end
  end
end

return M
