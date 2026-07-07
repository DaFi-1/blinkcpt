# blinkcpt

Autocomplete plugin for Neovim. Opens completion menu automatically as you type.

## Features

- Triggers completion on every alphanumeric character
- Skips completion after abbreviation expansion
- Enter confirms selection, Esc confirms and exits insert mode
- No dependencies, uses native Neovim completion

## Installation

### lazy.nvim

```lua
{ "DaFi-1/blinkcpt", config = function() require("blinkcpt").setup() end }
```

### Without plugin manager

Copy `lua/blinkcpt/init.lua` to `~/.config/nvim/lua/blinkcpt/init.lua` and add:

```lua
require("blinkcpt").setup()
```

## Usage

Just type. Completion menu opens automatically.

- **Tab / Shift-Tab** - navigate menu
- **Enter** - confirm selection
- **Esc** - confirm and exit insert mode
