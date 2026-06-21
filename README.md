# kurai-nvim

A Neovim colorscheme based on the kurai palette.

---

## Requirements

- Neovim 0.8+
- `termguicolors` enabled

---

## Installation

**lazy.nvim**

```lua
{
  "AnmiTaliDev/kurai-nvim",
  priority = 1000,
  config = function()
    vim.cmd("colorscheme kurai")
  end,
}
```

**packer.nvim**

```lua
use {
  "AnmiTaliDev/kurai-nvim",
  config = function()
    vim.cmd("colorscheme kurai")
  end,
}
```

**vim-plug**

```vim
Plug 'AnmiTaliDev/kurai-nvim'
colorscheme kurai
```

---

## Usage

```lua
vim.cmd("colorscheme kurai")
```

Or in Vimscript:

```vim
colorscheme kurai
```

## Plugin support

- nvim-treesitter
- nvim-lspconfig
- telescope.nvim
- nvim-tree.lua
- gitsigns.nvim
- indent-blankline.nvim / ibl
- which-key.nvim
- nvim-cmp
- bufferline.nvim
- nvim-notify

---

## Using the palette in your config

```lua
local p = require("kurai.palette")

vim.api.nvim_set_hl(0, "MyCustomGroup", {
  fg = p.syntax.blue,
  bg = p.base.bg_surface,
})
```

---

## License

CC BY-SA 4.0
