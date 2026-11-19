# About
A simple neovim plugin to insert symbols

# Example client
```lua
local m = require("snippets")

m.add_desc_compl('boo', 'Scary devil', '👻')
m.add_compl('cdot', '⋅')

vim.keymap.set('i', '<C-x><C-u>',  m.show_completion_list)
```
