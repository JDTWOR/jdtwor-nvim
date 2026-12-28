--- Paleta central: fondo transparente + acentos vivos.
local M = {}

--- Fondo de referencia: el que se ve en Kitty detrás del texto. Solo se usa
--- para calcular tintes; el tema nunca lo pinta en `Normal`.
M.base = "#11111b"

--- Mezcla `color` sobre `base`. `alpha` va de 0 (base) a 1 (color).
---@param color string
---@param alpha number
---@param base? string
---@return string
function M.blend(color, alpha, base)
  base = base or M.base
  local function channel(i)
    local a = tonumber(color:sub(i, i + 1), 16)
    local b = tonumber(base:sub(i, i + 1), 16)
    return math.floor(alpha * a + (1 - alpha) * b + 0.5)
  end
  return string.format("#%02x%02x%02x", channel(2), channel(4), channel(6))
end

M.colors = {
  -- Texto, de más a menos presencia
  fg = "#e2e4e6",
  fg_dim = "#a8adb4",
  comment = "#8089a0",
  fg_muted = "#7a808a",
  line_nr = "#565f6e",
  border = "#4a5170",
  whitespace = "#3b4058",
  guide = "#2a2e3d",

  -- Superficies
  black = "#15161a",
  surface = "#1a1c26",
  cursorline = "#1f2230",
  raised = "#262a3e",
  selection = "#363b54",

  -- Acentos
  red = "#f7768e",
  green = "#9ece6a",
  yellow = "#e0af68",
  blue = "#7aa2f7",
  magenta = "#bb9af7",
  cyan = "#7dcfff",
  orange = "#ff9e64",
  teal = "#73daca", -- reservado para el foco: selección, pestaña activa, modo normal
  pink = "#ff88c8",

  error = "#ff5c6c",
  warn = "#e0af68",
  info = "#7aa2f7",
  hint = "#1abc9c",
  ok = "#9ece6a",

  -- cterm: índices ANSI
  t = {
    fg = 254,
    fg_dim = 248,
    fg_muted = 244,
    comment = 246,
    line_nr = 242,
    border = 240,
    whitespace = 238,
    guide = 236,
    selection = 237,
    cursorline = 235,
    red = 197,
    green = 114,
    yellow = 221,
    blue = 111,
    magenta = 183,
    cyan = 117,
    white = 7,
    orange = 215,
    teal = 79,
    pink = 212,
  },
}

return M
