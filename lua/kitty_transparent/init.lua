--- jdtwor-theme — colorscheme con fondos transparentes (Kitty + `background_opacity`).
--- Repo: https://github.com/jdtwor/jdtwor-theme
local M = {}

--- Pinta una variante de `palette.variants`. Lo llaman los archivos de `colors/`.
---@param name string
function M.apply(name)
  vim.cmd.hi("clear")
  vim.g.colors_name = name
  vim.o.background = "dark"
  vim.o.termguicolors = true
  require("kitty_transparent.highlights").setup(require("kitty_transparent.palette").use(name))
end

--- Activa el colorscheme `kitty_transparent`.
--- Lazy: `jdtwor/jdtwor-theme` → `require("kitty_transparent").load()`
function M.load()
  vim.cmd.colorscheme("kitty_transparent")
end

--- Alias de conveniencia (estilo otros plugins).
M.setup = M.load

return M
