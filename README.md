# PurpleRemnants.nvim

A purple-dominant Neovim color theme with film-grain warmth. Four variants, zero font requirements.

## Variants

| Variant | Background | Feel |
|---------|-----------|------|
| `default` | Dark | Warm brown-purple — aged film canvas |
| `dawn` | **Light** | Pale lavender — purple ink on morning paper |
| `dusk` | Dark | Cold indigo — electric neon violet |
| `ember` | Dark | Crimson-purple — blazing orange-red fire |

## Requirements

- Neovim 0.9+
- True color terminal (`set termguicolors`)

## Installation

```lua
{
  "PurpleRemnants/PurpleRemnants-vim-theme",
  priority = 1000,
  config = function()
    vim.cmd.colorscheme("purpleremnants")
  end,
}
```

## Usage

```vim
colorscheme purpleremnants
colorscheme purpleremnants-dawn
colorscheme purpleremnants-dusk
colorscheme purpleremnants-ember
```

```lua
require("purpleremnants").load("dawn")  -- "default" | "dawn" | "dusk" | "ember"
```

## Fonts

No special font is required. Icons use standard Unicode symbols available in every system font:

| Symbol | Meaning |
|--------|---------|
| `●` | Code / source files |
| `◆` | Config / data files |
| `▪` | Text / docs / images |
| `▸ ▾` | Folder closed / open |
| `○` | Empty folder |

Works in any terminal — gnome-terminal, iTerm2, Alacritty, Kitty, WezTerm, Windows Terminal, and more.

## Supported Plugins

<details>
<summary>Plugin list</summary>

| Plugin | Source |
|--------|--------|
| [aerial.nvim](https://github.com/stevearc/aerial.nvim) | [`plugins/aerial.lua`](lua/purpleremnants/highlights/plugins/aerial.lua) |
| [blink.cmp](https://github.com/Saghen/blink.cmp) | [`plugins/blink.lua`](lua/purpleremnants/highlights/plugins/blink.lua) |
| [bufferline.nvim](https://github.com/akinsho/bufferline.nvim) | [`plugins/bufferline.lua`](lua/purpleremnants/highlights/plugins/bufferline.lua) |
| [nvim-cmp](https://github.com/hrsh7th/nvim-cmp) | [`plugins/cmp.lua`](lua/purpleremnants/highlights/plugins/cmp.lua) |
| [nvim-dap](https://github.com/mfussenegger/nvim-dap) + dap-ui | [`plugins/dap.lua`](lua/purpleremnants/highlights/plugins/dap.lua) |
| [dashboard-nvim](https://github.com/nvimdev/dashboard-nvim) + alpha | [`plugins/dashboard.lua`](lua/purpleremnants/highlights/plugins/dashboard.lua) |
| [nvim-web-devicons](https://github.com/nvim-tree/nvim-web-devicons) | [`plugins/devicons.lua`](lua/purpleremnants/highlights/plugins/devicons.lua) |
| [flash.nvim](https://github.com/folke/flash.nvim) | [`plugins/flash.lua`](lua/purpleremnants/highlights/plugins/flash.lua) |
| [gitsigns.nvim](https://github.com/lewis6991/gitsigns.nvim) | [`plugins/gitsigns.lua`](lua/purpleremnants/highlights/plugins/gitsigns.lua) |
| [grug-far.nvim](https://github.com/MagicDuck/grug-far.nvim) | [`plugins/grug_far.lua`](lua/purpleremnants/highlights/plugins/grug_far.lua) |
| [vim-illuminate](https://github.com/RRethy/vim-illuminate) | [`plugins/illuminate.lua`](lua/purpleremnants/highlights/plugins/illuminate.lua) |
| [indent-blankline.nvim](https://github.com/lukas-reineke/indent-blankline.nvim) | [`plugins/indent_blankline.lua`](lua/purpleremnants/highlights/plugins/indent_blankline.lua) |
| [lazy.nvim](https://github.com/folke/lazy.nvim) | [`plugins/lazy.lua`](lua/purpleremnants/highlights/plugins/lazy.lua) |
| [lspsaga.nvim](https://github.com/glepnir/lspsaga.nvim) | [`plugins/lspsaga.lua`](lua/purpleremnants/highlights/plugins/lspsaga.lua) |
| [lualine.nvim](https://github.com/nvim-lualine/lualine.nvim) | [`plugins/lualine.lua`](lua/purpleremnants/highlights/plugins/lualine.lua) |
| [nvim-navic](https://github.com/SmiteshP/nvim-navic) | [`plugins/navic.lua`](lua/purpleremnants/highlights/plugins/navic.lua) |
| [neo-tree.nvim](https://github.com/nvim-neo-tree/neo-tree.nvim) | [`plugins/neo_tree.lua`](lua/purpleremnants/highlights/plugins/neo_tree.lua) |
| [neogit](https://github.com/NeogitOrg/neogit) | [`plugins/neogit.lua`](lua/purpleremnants/highlights/plugins/neogit.lua) |
| [noice.nvim](https://github.com/folke/noice.nvim) | [`plugins/noice.lua`](lua/purpleremnants/highlights/plugins/noice.lua) |
| [nvim-notify](https://github.com/rcarriga/nvim-notify) | [`plugins/notify.lua`](lua/purpleremnants/highlights/plugins/notify.lua) |
| [nvim-tree.lua](https://github.com/nvim-tree/nvim-tree.lua) | [`plugins/nvimtree.lua`](lua/purpleremnants/highlights/plugins/nvimtree.lua) |
| [rainbow-delimiters.nvim](https://github.com/HiPhish/rainbow-delimiters.nvim) | [`plugins/rainbow_delimiters.lua`](lua/purpleremnants/highlights/plugins/rainbow_delimiters.lua) |
| [render-markdown.nvim](https://github.com/MeanderingProgrammer/render-markdown.nvim) | [`plugins/render_markdown.lua`](lua/purpleremnants/highlights/plugins/render_markdown.lua) |
| [telescope.nvim](https://github.com/nvim-telescope/telescope.nvim) | [`plugins/telescope.lua`](lua/purpleremnants/highlights/plugins/telescope.lua) |
| [nvim-treesitter-context](https://github.com/nvim-treesitter/nvim-treesitter-context) | [`plugins/treesitter_context.lua`](lua/purpleremnants/highlights/plugins/treesitter_context.lua) |
| [trouble.nvim](https://github.com/folke/trouble.nvim) | [`plugins/trouble.lua`](lua/purpleremnants/highlights/plugins/trouble.lua) |
| [which-key.nvim](https://github.com/folke/which-key.nvim) | [`plugins/which_key.lua`](lua/purpleremnants/highlights/plugins/which_key.lua) |

</details>

## Adding a Plugin

1. Create `lua/purpleremnants/highlights/plugins/myplugin.lua`:

```lua
return function(hi, c, _opts)
  hi(0, "MyPluginNormal", { fg = c.fg,     bg = c.bg_float })
  hi(0, "MyPluginBorder", { fg = c.border, bg = c.bg_float })
  hi(0, "MyPluginTitle",  { fg = c.purple, bold = true })
end
```

2. Register in `lua/purpleremnants/highlights/plugins/init.lua`:

```lua
local plugins = {
  -- ...
  "myplugin",
}
```

A broken plugin file prints a warning and does not crash the theme.

## VSCode

Four color themes are in `extras/vscode/`.

```sh
cd extras/vscode
npm install --prefix ~/.npm-global @vscode/vsce
~/.npm-global/node_modules/.bin/vsce package
code --install-extension purpleremnants-1.0.0.vsix
```

**File → Preferences → Color Theme** → pick a variant.

## License

MIT
