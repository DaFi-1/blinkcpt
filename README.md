# blinkcpt

Autocomplete plugin for Neovim. Opens completion menu automatically as you type.

## Installation

### lazy.nvim

```lua
{ "DaFi-1/blinkcpt" }
```

### Without plugin manager

Copy `lua/blinkcpt/init.lua` to `~/.config/nvim/lua/blinkcpt/init.lua` and add:

```lua
require("blinkcpt")
```

## Usage

Just type. Completion menu opens automatically.

- **Tab / Shift-Tab** - navigate menu
- **Enter** - confirm selection
- **Esc** - confirm and exit insert mode
