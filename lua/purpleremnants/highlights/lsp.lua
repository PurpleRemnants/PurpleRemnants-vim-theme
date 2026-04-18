-- purpleremnants.nvim — LSP highlights
-- Diagnostics (signs, virtual text, underlines) + semantic tokens (@lsp.*).

local M = {}

function M.apply(hi, c, _opts)
  -- ── Diagnostics ────────────────────────────────────────────────────────────
  hi(0, "DiagnosticError",          { fg = c.red })
  hi(0, "DiagnosticWarn",           { fg = c.yellow })
  hi(0, "DiagnosticInfo",           { fg = c.blue })
  hi(0, "DiagnosticHint",           { fg = c.fg_muted })

  hi(0, "DiagnosticUnderlineError", { undercurl = true, sp = c.red })
  hi(0, "DiagnosticUnderlineWarn",  { undercurl = true, sp = c.yellow })
  hi(0, "DiagnosticUnderlineInfo",  { undercurl = true, sp = c.blue })
  hi(0, "DiagnosticUnderlineHint",  { undercurl = true, sp = c.fg_muted })

  hi(0, "DiagnosticVirtualTextError", { fg = c.red,      bg = c.diag_error_bg, italic = true })
  hi(0, "DiagnosticVirtualTextWarn",  { fg = c.yellow,   bg = c.diag_warn_bg,  italic = true })
  hi(0, "DiagnosticVirtualTextInfo",  { fg = c.blue,     bg = c.diag_info_bg,  italic = true })
  hi(0, "DiagnosticVirtualTextHint",  { fg = c.fg_muted, bg = c.diag_hint_bg,  italic = true })

  hi(0, "DiagnosticSignError",      { fg = c.red })
  hi(0, "DiagnosticSignWarn",       { fg = c.yellow })
  hi(0, "DiagnosticSignInfo",       { fg = c.blue })
  hi(0, "DiagnosticSignHint",       { fg = c.fg_muted })
  hi(0, "DiagnosticUnnecessary",    { fg = c.fg_subtle, italic = true })
  hi(0, "DiagnosticDeprecated",     { fg = c.fg_subtle, strikethrough = true })

  -- LSP reference highlights
  hi(0, "LspReferenceText",         { bg = c.bg_select })
  hi(0, "LspReferenceRead",         { bg = c.bg_select })
  hi(0, "LspReferenceWrite",        { bg = c.bg_select, bold = true })
  hi(0, "LspInlayHint",             { fg = c.fg_dark,   bg = c.bg_sidebar, italic = true })
  hi(0, "LspCodeLens",              { fg = c.fg_subtle, italic = true })
  hi(0, "LspCodeLensSeparator",     { fg = c.border })

  -- ── Semantic tokens (@lsp.type.*) ──────────────────────────────────────────
  hi(0, "@lsp.type.class",          { fg = c.type,     italic = true })
  hi(0, "@lsp.type.enum",           { fg = c.type,     italic = true })
  hi(0, "@lsp.type.interface",      { fg = c.type,     italic = true })
  hi(0, "@lsp.type.struct",         { fg = c.type,     italic = true })
  hi(0, "@lsp.type.function",       { fg = c.func,     bold = true })
  hi(0, "@lsp.type.method",         { fg = c.func,     bold = true })
  hi(0, "@lsp.type.variable",       { fg = c.variable })
  hi(0, "@lsp.type.parameter",      { fg = c.variable })
  hi(0, "@lsp.type.property",       { fg = c.variable })
  hi(0, "@lsp.type.keyword",        { fg = c.keyword,  italic = true })
  hi(0, "@lsp.type.string",         { fg = c.string })
  hi(0, "@lsp.type.number",         { fg = c.number })
  hi(0, "@lsp.type.operator",       { fg = c.operator })
  hi(0, "@lsp.type.namespace",      { fg = c.type,     italic = true })
  hi(0, "@lsp.type.macro",          { fg = c.keyword })
  hi(0, "@lsp.type.decorator",      { fg = c.yellow })

  hi(0, "@lsp.typemod.function.defaultLibrary", { fg = c.func,     italic = true })
  hi(0, "@lsp.typemod.variable.defaultLibrary", { fg = c.variable, italic = true })
end

return M
