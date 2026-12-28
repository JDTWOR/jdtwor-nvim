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

local base = {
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
  teal = "#73daca", -- foco (selección, pestaña activa, modo normal) y macros
  pink = "#ff88c8",

  -- Código que acompaña: los mismos tonos, más suaves
  field = "#eba0c8", -- `user.email`
  param = "#a8d8f0", -- parámetros
  module = "#8fa3c8", -- `axum::extract::`
  operator = "#6fa8c4",

  -- Código que buscas con la vista
  string = "#9ece6a",
  type = "#e0af68",
  func = "#7aa2f7",
  keyword = "#bb9af7",
  constant = "#ff9e64",
  macro = "#73daca",
  escape = "#ff88c8",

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
    field = 176,
    param = 153,
    variable = 223,
    module = 110,
    operator = 74,
    string = 114,
    type = 221,
    func = 111,
    keyword = 183,
    constant = 215,
    macro = 79,
    escape = 212,
  },
}

--- Variantes: solo lo que cambia respecto a `base`. Cada una es un colorscheme.
M.variants = {
  kitty_transparent = {},

  -- Catppuccin Mocha: los mismos colores que la terminal.
  kitty_mocha = {
    fg = "#cdd6f4",
    fg_dim = "#a6adc8",
    comment = "#7f849c",
    fg_muted = "#7f849c",
    line_nr = "#585b70",
    border = "#45475a",
    whitespace = "#45475a",
    guide = "#2a2b3c",
    black = "#11111b",
    surface = "#181825",
    cursorline = "#1e1e2e",
    raised = "#313244",
    selection = "#45475a",
    red = "#f38ba8",
    green = "#a6e3a1",
    yellow = "#f9e2af",
    blue = "#89b4fa",
    magenta = "#cba6f7",
    cyan = "#89dceb",
    orange = "#fab387",
    teal = "#94e2d5",
    pink = "#f5c2e7",
    warn = "#f9e2af",
    info = "#89b4fa",
    hint = "#94e2d5",
    ok = "#a6e3a1",
    string = "#a6e3a1",
    type = "#f9e2af",
    func = "#89b4fa",
    keyword = "#cba6f7",
    constant = "#fab387",
    macro = "#94e2d5",
    escape = "#f38ba8",
    field = "#f5c2e7",
    param = "#ee99a0",
    module = "#9399b2",
    operator = "#7fbccb",
  },

  -- Rosé Pine: cálida y con pocos tonos.
  kitty_rose = {
    fg = "#e0def4",
    fg_dim = "#a5a1bf",
    comment = "#817c9c",
    fg_muted = "#817c9c",
    line_nr = "#5b5775",
    border = "#524f67",
    whitespace = "#403d52",
    guide = "#2a2738",
    black = "#191724",
    surface = "#1c1929",
    cursorline = "#21202e",
    raised = "#2f2b42",
    selection = "#403d52",
    red = "#eb6f92",
    green = "#8fc7a6",
    yellow = "#f6c177",
    blue = "#6fb3cf",
    magenta = "#c4a7e7",
    cyan = "#9ccfd8",
    orange = "#ea9a97",
    teal = "#9ccfd8",
    pink = "#ebbcba",
    warn = "#f6c177",
    info = "#9ccfd8",
    hint = "#c4a7e7",
    ok = "#8fc7a6",
    string = "#f6c177",
    type = "#9ccfd8",
    func = "#ebbcba",
    keyword = "#4fa3c7",
    constant = "#eb6f92",
    macro = "#95d1a8",
    escape = "#eb6f92",
    field = "#d3c7ea",
    param = "#c08cf0",
    module = "#908caa",
    operator = "#7f93b5",
  },

  -- Kanagawa: tinta y tonos de tierra, la más tranquila.
  kitty_kanagawa = {
    fg = "#dcd7ba",
    fg_dim = "#a6a69c",
    comment = "#858079",
    fg_muted = "#858079",
    line_nr = "#5c5c6b",
    border = "#54546d",
    whitespace = "#3f3f52",
    guide = "#2a2a37",
    black = "#16161d",
    surface = "#1a1a22",
    cursorline = "#22222d",
    raised = "#2d2d3d",
    selection = "#363646",
    red = "#e46876",
    green = "#98bb6c",
    yellow = "#e6c384",
    blue = "#7e9cd8",
    magenta = "#a48dcb",
    cyan = "#7fb4ca",
    orange = "#ffa066",
    teal = "#7aa89f",
    pink = "#d27e99",
    warn = "#ff9e3b",
    info = "#7fb4ca",
    hint = "#7aa89f",
    ok = "#98bb6c",
    string = "#98bb6c",
    type = "#7ab8a6",
    func = "#7e9cd8",
    keyword = "#b48ad6",
    constant = "#ffa066",
    macro = "#e46876",
    escape = "#d27e99",
    field = "#e6c384",
    param = "#e0a0a0",
    module = "#9a9bb0",
    operator = "#c0a36e",
  },

  -- Drácula con un punto de neón.
  kitty_dracula = {
    fg = "#f8f8ff",
    fg_dim = "#b0b4c8",
    comment = "#7c88c0",
    fg_muted = "#7f86a3",
    line_nr = "#565b78",
    border = "#4d5270",
    whitespace = "#44475a",
    guide = "#2a2c3a",
    black = "#15161e",
    surface = "#1a1b26",
    cursorline = "#21222c",
    raised = "#2d2f3e",
    selection = "#44475a",
    red = "#ff4060",
    green = "#3dff7c",
    yellow = "#f3ff6b",
    blue = "#4fe3ff",
    magenta = "#b57bff",
    cyan = "#4fe3ff",
    orange = "#ffa94d",
    teal = "#2ff0c0",
    pink = "#ff5cc0",
    error = "#ff4060",
    warn = "#ffa94d",
    info = "#4fe3ff",
    hint = "#2ff0c0",
    ok = "#3dff7c",
    string = "#f3ff6b",
    type = "#4fe3ff",
    func = "#3dff7c",
    keyword = "#ff5cc0",
    constant = "#b57bff",
    macro = "#2ff0c0",
    escape = "#ff5cc0",
    field = "#d3b5ff",
    param = "#ffa94d",
    variable = "#cfdcf0", -- gris azulado: neutro, menos brillante que el texto
    module = "#93a0d6",
    operator = "#e07ab8",
  },

  -- Neón: Drácula con la saturación al máximo.
  kitty_neon = {
    fg = "#f8f8ff",
    fg_dim = "#b0b4c8",
    comment = "#7a86c8",
    fg_muted = "#7f86a3",
    line_nr = "#565b78",
    border = "#4d5270",
    whitespace = "#44475a",
    guide = "#2a2c3a",
    black = "#15161e",
    surface = "#1a1b26",
    cursorline = "#21222c",
    raised = "#2d2f3e",
    selection = "#44475a",
    red = "#ff3355",
    green = "#1fff6a",
    yellow = "#efff3d",
    blue = "#1fdcff",
    magenta = "#a764ff",
    cyan = "#1fdcff",
    orange = "#ff9a2e",
    teal = "#00f0b5",
    pink = "#ff3db5",
    error = "#ff3355",
    warn = "#ff9a2e",
    info = "#1fdcff",
    hint = "#00f0b5",
    ok = "#1fff6a",
    string = "#efff3d",
    type = "#1fdcff",
    func = "#1fff6a",
    keyword = "#ff3db5",
    constant = "#a764ff",
    macro = "#00f0b5",
    escape = "#ff3db5",
    field = "#cf9fff",
    param = "#ff9a2e",
    variable = "#cfdcf5", -- gris azulado: neutro, menos brillante que el texto
    module = "#8c9be0",
    operator = "#e667b5",
  },
}

--- Colores activos. La tabla es siempre la misma; `use` cambia su contenido.
M.colors = {}

---@param name string  una clave de `M.variants`
function M.use(name)
  for key, value in pairs(vim.tbl_extend("force", base, M.variants[name])) do
    M.colors[key] = value
  end
  -- Las variantes que no dicen nada usan el color del texto.
  M.colors.variable = M.variants[name].variable or M.colors.fg
  return M.colors
end

M.use("kitty_transparent")

return M
