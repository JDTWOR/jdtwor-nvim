-- Lo encuentra solo lualine con `theme = "auto"`, por el nombre del colorscheme.
local c = require("kitty_transparent.palette").colors

local function mode(color)
  return {
    a = { fg = c.black, bg = color, gui = "bold" },
    b = { fg = color, bg = c.raised },
    c = { fg = c.fg_dim, bg = "NONE" },
  }
end

return {
  normal = mode(c.teal),
  insert = mode(c.green),
  visual = mode(c.magenta),
  replace = mode(c.red),
  command = mode(c.orange),
  terminal = mode(c.blue),
  inactive = {
    a = { fg = c.fg_muted, bg = "NONE" },
    b = { fg = c.fg_muted, bg = "NONE" },
    c = { fg = c.fg_muted, bg = "NONE" },
  },
}
