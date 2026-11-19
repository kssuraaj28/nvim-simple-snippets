# Startup
Files in `plugin/` in rtp are only automatically sourced during
nvim startup.
 
After startup, use `:runtime plugin/filename` to source the file

# `lua` vs `plugin`. 
`lua` things are not automatically sourced.
`plugin` things are

# Getting lua values from vimscript
`luaeval` and `v:lua`
If you do :lua, you aren't really getting a value

# Complete functions
You could add functions to the complete option
Take two args findstart and base.
findstart is essentially bool encoded as an int.
For every completion (<C-n>), this function is called twice.
With findstart 1 once and then 0.
This interface is a little sus

# Another way 
Instead of using the `complete` option, 
use `vim.fn.complete`.
This lets you open the completion menu with custom entries.
This is what I'm going to do


----
