local M = {}
local compls = {}

-- TODO: Add description in the completion menu
function M.add_desc_compl(inp_str, description, replacement)
    -- TODO: No spaces in the input string
    compls[inp_str] = replacement
end

function M.add_compl(inp_str, replacement)
    M.add_desc_compl(inp_str, inp_str, replacement)
end

-- start is the column number you start replacing from
-- base is the word till the cursor
local function get_start_base()
  local col = vim.fn.col('.') -- column of cursor
  local before = vim.api.nvim_get_current_line():sub(1, col - 1)
  -- Not a fan of the way I'm doing this
  -- I could even be doing a for loop 
  local start = vim.fn.match(before, [[\k*$]]) + 1 
  return start, before:sub(start)
end

-- I don't like the current algorithm.
-- ss1 should be able to do s₁ 
local function base_to_compl_items(base)
  local items = {}
  for name, sym in pairs(compls) do
    if vim.startswith(name, base) then
      table.insert(items, { word = sym, abbr = name, menu = sym, }) 
      -- TODO: equal = 1? I don't know why that might make sense
    end
  end
  return items
end

function M.show_completion_list()
  local start, base = get_start_base()
  local items = base_to_compl_items(base)
  vim.fn.complete(start, items)
  -- This always leaves the cursor at the end. 
  -- There's a hacky  CompleteDone autocommand way do to it.
  -- I'm not going to
end


return M
-- TODO: Use a language server to make sure that I'm writing good lua
-- vim.keymap.set('i', '<C-x><C-u>',  show_completion_list)
