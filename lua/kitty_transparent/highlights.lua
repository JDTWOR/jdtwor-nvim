local palette = require("kitty_transparent.palette")

local M = {}

---@param c table Paleta (`require("kitty_transparent.palette").colors`).
function M.setup(c)
  local none = "NONE"

  ---@param group string
  ---@param opts vim.api.keyset.highlight
  local function hl(group, opts)
    opts.force = true
    vim.api.nvim_set_hl(0, group, opts)
  end

  -- ─── Core ─────────────────────────────────────────────────
  hl("Normal", { fg = c.fg, bg = none, ctermfg = c.t.fg, ctermbg = none })
  hl("NormalNC", { fg = c.fg_dim, bg = none, ctermfg = c.t.fg_dim, ctermbg = none })
  hl("NonText", { fg = c.fg_muted, bg = none, ctermfg = c.t.fg_muted, ctermbg = none })
  hl("EndOfBuffer", { fg = c.fg_muted, bg = none, ctermfg = c.t.fg_muted, ctermbg = none })
  hl("Whitespace", { fg = c.whitespace, bg = none, ctermfg = c.t.whitespace, ctermbg = none })

  hl("Cursor", { fg = c.black, bg = c.cyan, bold = true, ctermfg = 16, ctermbg = c.t.cyan })
  hl("lCursor", { link = "Cursor" })
  hl("CursorIM", { link = "Cursor" })
  hl("TermCursor", { link = "Cursor" })
  hl("TermCursorNC", { fg = c.fg_dim, bg = c.selection, ctermfg = c.t.fg_dim, ctermbg = c.t.selection })

  hl("Visual", { fg = none, bg = c.selection, ctermfg = none, ctermbg = c.t.selection })
  hl("VisualNOS", { link = "Visual" })

  hl("CursorLine", { bg = c.cursorline, ctermbg = c.t.cursorline })
  hl("CursorLineNr", { fg = c.orange, bg = none, bold = true, ctermfg = c.t.orange, ctermbg = none })
  hl("CursorColumn", { bg = none, ctermbg = none })

  hl("LineNr", { fg = c.line_nr, bg = none, ctermfg = c.t.line_nr, ctermbg = none })
  hl("LineNrAbove", { link = "LineNr" })
  hl("LineNrBelow", { link = "LineNr" })

  hl("Folded", { fg = c.comment, bg = none, italic = true, ctermfg = c.t.comment, ctermbg = none })
  hl("FoldColumn", { fg = c.line_nr, bg = none, ctermfg = c.t.line_nr, ctermbg = none })
  hl("SignColumn", { bg = none, ctermbg = none })
  hl("ColorColumn", { bg = c.surface, ctermbg = 235 })

  hl("WinSeparator", { fg = c.border, bg = none, ctermfg = c.t.border, ctermbg = none })
  hl("VertSplit", { link = "WinSeparator" })

  hl("StatusLine", { fg = c.fg, bg = none, ctermfg = c.t.fg, ctermbg = none, reverse = false })
  hl("StatusLineNC", { fg = c.fg_muted, bg = none, ctermfg = c.t.fg_muted, ctermbg = none })
  hl("StatusLineTerm", { link = "StatusLine" })
  hl("StatusLineTermNC", { link = "StatusLineNC" })
  hl("TabLine", { fg = c.fg_dim, bg = c.surface, ctermfg = c.t.fg_dim, ctermbg = 234 })
  hl("TabLineFill", { bg = none, ctermbg = none })
  hl("TabLineSel", { fg = c.teal, bg = none, bold = true, ctermfg = c.t.teal, ctermbg = none })

  hl("Title", { fg = c.blue, bold = true, ctermfg = c.t.blue, ctermbg = none })
  hl("SpecialKey", { fg = c.pink, bg = none, ctermfg = c.t.pink, ctermbg = none })

  hl("Pmenu", { fg = c.fg, bg = c.surface, ctermfg = c.t.fg, ctermbg = 234 })
  hl("PmenuSel", { fg = c.black, bg = c.teal, bold = true, ctermfg = 16, ctermbg = c.t.teal })
  hl("PmenuSbar", { bg = c.surface, ctermbg = 234 })
  hl("PmenuThumb", { bg = c.fg_muted, ctermbg = c.t.fg_muted })
  hl("PmenuExtra", { fg = c.fg_dim, bg = c.surface, ctermfg = c.t.fg_dim, ctermbg = 234 })
  hl("PmenuExtraSel", { link = "PmenuSel" })

  hl("WildMenu", { link = "PmenuSel" })

  hl("NormalFloat", { fg = c.fg, bg = none, ctermfg = c.t.fg, ctermbg = none })
  hl("FloatBorder", { fg = c.border, bg = none, ctermfg = c.t.border, ctermbg = none })
  hl("FloatTitle", { fg = c.cyan, bold = true, ctermfg = c.t.cyan, ctermbg = none })

  hl("MsgArea", { link = "Normal" })
  hl("ModeMsg", { fg = c.green, bold = true, ctermfg = c.t.green, ctermbg = none })
  hl("MoreMsg", { link = "ModeMsg" })
  hl("Question", { fg = c.yellow, ctermfg = c.t.yellow, ctermbg = none })
  hl("WarningMsg", { fg = c.warn, ctermfg = c.t.yellow, ctermbg = none })
  hl("ErrorMsg", { fg = c.error, bold = true, ctermfg = c.t.red, ctermbg = none })
  hl("NvimInternalError", { fg = c.black, bg = c.error, bold = true, ctermfg = 16, ctermbg = c.t.red })

  -- ─── Sintaxis (vim) ───────────────────────────────────────
  hl("Comment", { fg = c.comment, bg = none, italic = true, ctermfg = c.t.comment, ctermbg = none })
  hl("Constant", { fg = c.constant, bg = none, ctermfg = c.t.constant, ctermbg = none })
  hl("String", { fg = c.string, bg = none, ctermfg = c.t.string, ctermbg = none })
  hl("Character", { link = "String" })
  hl("Number", { fg = c.constant, bg = none, ctermfg = c.t.constant, ctermbg = none })
  hl("Boolean", { link = "Number" })
  hl("Float", { link = "Number" })

  hl("Identifier", { fg = c.field, bg = none, ctermfg = c.t.field, ctermbg = none })
  hl("Function", { fg = c.func, bg = none, bold = false, ctermfg = c.t.func, ctermbg = none })

  hl("Statement", { fg = c.keyword, bg = none, ctermfg = c.t.keyword, ctermbg = none })
  hl("Conditional", { link = "Statement" })
  hl("Repeat", { link = "Statement" })
  hl("Label", { link = "Statement" })
  hl("Operator", { fg = c.operator, bg = none, ctermfg = c.t.operator, ctermbg = none })
  hl("Keyword", { link = "Statement" })
  hl("Exception", { link = "Statement" })

  hl("PreProc", { fg = c.keyword, bg = none, ctermfg = c.t.keyword, ctermbg = none })
  hl("Include", { link = "PreProc" })
  hl("Define", { link = "PreProc" })
  hl("Macro", { fg = c.macro, bg = none, ctermfg = c.t.macro, ctermbg = none })
  hl("PreCondit", { link = "PreProc" })

  hl("Type", { fg = c.type, bg = none, ctermfg = c.t.type, ctermbg = none })
  hl("StorageClass", { link = "Type" })
  hl("Structure", { link = "Type" })
  hl("Typedef", { link = "Type" })

  hl("Special", { fg = c.escape, bg = none, ctermfg = c.t.escape, ctermbg = none })
  hl("SpecialChar", { link = "Special" })
  hl("Tag", { link = "Special" })
  hl("Delimiter", { fg = c.fg_dim, bg = none, ctermfg = c.t.fg_dim, ctermbg = none })
  hl("SpecialComment", { fg = c.fg_muted, bg = none, italic = true, ctermfg = c.t.fg_muted, ctermbg = none })
  hl("Debug", { link = "Special" })

  hl("Underlined", { fg = c.blue, underline = true, ctermfg = c.t.blue, ctermbg = none })
  hl("Ignore", { fg = c.fg_muted, bg = none, ctermfg = c.t.fg_muted, ctermbg = none })
  hl(
    "Error",
    { fg = c.error, bg = none, undercurl = true, sp = c.error, bold = true, ctermfg = c.t.red, ctermbg = none }
  )
  hl("Todo", { fg = c.black, bg = c.yellow, bold = true, ctermfg = 16, ctermbg = c.t.yellow })

  hl(
    "MatchParen",
    { fg = c.cyan, bg = c.selection, bold = true, sp = c.cyan, underline = true, ctermfg = c.t.cyan, ctermbg = 236 }
  )

  hl("Directory", { fg = c.blue, bg = none, ctermfg = c.t.blue, ctermbg = none })
  hl("Conceal", { fg = c.fg_muted, bg = none, ctermfg = c.t.fg_muted, ctermbg = none })

  -- ─── Treesitter (0.9+) ────────────────────────────────────
  hl("@comment", { link = "Comment" })
  hl("@comment.documentation", { link = "Comment" })
  hl("@variable", { fg = c.variable, bg = none, ctermfg = c.t.variable, ctermbg = none })
  hl("@variable.builtin", { fg = c.constant, bg = none, ctermfg = c.t.constant, ctermbg = none })
  hl("@variable.parameter", { fg = c.param, bg = none, italic = true, ctermfg = c.t.param, ctermbg = none })
  hl("@constant", { link = "Constant" })
  hl("@constant.builtin", { link = "Constant" })
  hl("@constant.macro", { link = "Define" })
  hl("@module", { fg = c.module, bg = none, ctermfg = c.t.module, ctermbg = none })
  hl("@label", { fg = c.keyword, bg = none, ctermfg = c.t.keyword, ctermbg = none })
  hl("@string", { link = "String" })
  hl("@string.documentation", { link = "Comment" })
  hl("@string.regexp", { fg = c.constant, bg = none, ctermfg = c.t.constant, ctermbg = none })
  hl("@string.escape", { fg = c.escape, bg = none, ctermfg = c.t.escape, ctermbg = none })
  hl("@string.special", { link = "SpecialChar" })
  hl("@character", { link = "Character" })
  hl("@character.special", { link = "SpecialChar" })
  hl("@boolean", { link = "Boolean" })
  hl("@number", { link = "Number" })
  hl("@type", { link = "Type" })
  hl("@type.builtin", { link = "Type" })
  hl("@type.definition", { link = "Typedef" })
  hl("@attribute", { fg = c.macro, bg = none, ctermfg = c.t.macro, ctermbg = none })
  hl("@property", { fg = c.field, bg = none, ctermfg = c.t.field, ctermbg = none })
  hl("@variable.member", { link = "@property" })
  hl("@function", { link = "Function" })
  hl("@function.builtin", { link = "Function" })
  hl("@function.call", { link = "Function" })
  hl("@function.method", { link = "Function" })
  hl("@function.macro", { link = "Macro" })
  -- `new Error()` y `HTTPException()` son tipos; en Go y Lua la consulta marca otra cosa.
  hl("@constructor", { link = "@type" })
  hl("@constructor.go", { link = "@function" })
  hl("@constructor.lua", { link = "@punctuation.bracket" })
  hl("@operator", { link = "Operator" })
  hl("@keyword", { link = "Keyword" })
  hl("@keyword.coroutine", { link = "Keyword" })
  hl("@keyword.function", { link = "Keyword" })
  hl("@keyword.operator", { link = "Keyword" }) -- `not`, `in`, `as`
  hl("@keyword.import", { link = "Include" })
  hl("@keyword.type", { link = "Keyword" })
  hl("@keyword.modifier", { link = "Keyword" })
  hl("@keyword.repeat", { link = "Repeat" })
  hl("@keyword.return", { link = "Keyword" })
  hl("@keyword.debug", { link = "Debug" })
  hl("@keyword.exception", { link = "Exception" })
  hl("@keyword.directive", { link = "PreProc" })
  hl("@keyword.directive.define", { link = "Define" })
  hl("@punctuation.delimiter", { link = "Delimiter" })
  hl("@punctuation.bracket", { fg = c.fg_dim, bg = none, ctermfg = c.t.fg_dim, ctermbg = none })
  hl("@punctuation.special", { link = "Special" })
  hl("@markup.strong", { bold = true })
  hl("@markup.italic", { italic = true })
  hl("@markup.underline", { underline = true })
  hl("@markup.strikethrough", { strikethrough = true })
  hl("@markup.heading", { fg = c.blue, bold = true, ctermfg = c.t.blue, ctermbg = none })
  hl("@markup.quote", { fg = c.fg_dim, italic = true, ctermfg = c.t.fg_dim, ctermbg = none })
  hl("@markup.math", { fg = c.cyan, bg = none, ctermfg = c.t.cyan, ctermbg = none })
  hl("@markup.environment", { fg = c.magenta, bg = none, ctermfg = c.t.magenta, ctermbg = none })
  hl("@markup.link", { fg = c.blue, underline = true, ctermfg = c.t.blue, ctermbg = none })
  hl("@markup.link.url", { fg = c.cyan, underline = true, italic = true, ctermfg = c.t.cyan, ctermbg = none })
  hl("@markup.raw", { fg = c.green, bg = none, ctermfg = c.t.green, ctermbg = none })
  hl("@markup.list", { fg = c.magenta, bg = none, bold = true, ctermfg = c.t.magenta, ctermbg = none })
  hl("@diff.plus", { fg = c.ok, bg = palette.blend(c.ok, 0.14), ctermfg = c.t.green, ctermbg = 22 })
  hl("@diff.minus", { fg = c.error, bg = palette.blend(c.error, 0.14), ctermfg = c.t.red, ctermbg = 52 })
  hl("@diff.delta", { fg = c.yellow, bg = palette.blend(c.yellow, 0.14), ctermfg = c.t.yellow, ctermbg = 58 })
  hl("@tag", { fg = c.func, bg = none, ctermfg = c.t.func, ctermbg = none })
  hl("@tag.attribute", { fg = c.type, bg = none, ctermfg = c.t.type, ctermbg = none })
  hl("@tag.delimiter", { fg = c.fg_dim, bg = none, ctermfg = c.t.fg_dim, ctermbg = none })

  -- ─── LSP semántico ────────────────────────────────────────
  -- El LSP pinta encima de treesitter y llega más tarde. Solo se le da color
  -- donde sabe algo más; el resto queda vacío para que nada cambie al cargar.
  for _, kind in ipairs({
    "variable",
    "keyword",
    "comment",
    "string",
    "number",
    "boolean",
    "operator",
    "modifier",
    "regexp",
    "unresolvedReference",
  }) do
    hl("@lsp.type." .. kind, {})
  end
  for _, mod in ipairs({ "readonly", "typeHint", "deprecated" }) do
    hl("@lsp.mod." .. mod, {})
  end
  for kind, group in pairs({
    namespace = "@module",
    type = "@type",
    class = "@type",
    enum = "@type",
    interface = "@type",
    struct = "@type",
    typeAlias = "@type",
    typeParameter = "@type",
    builtinType = "@type.builtin",
    selfTypeKeyword = "@type.builtin",
    parameter = "@variable.parameter",
    selfKeyword = "@variable.builtin",
    property = "@property",
    enumMember = "@constant",
    const = "@constant",
    static = "@constant",
    ["function"] = "@function",
    method = "@function.method",
    macro = "@function.macro",
    decorator = "@attribute",
    escapeSequence = "@string.escape",
    formatSpecifier = "@punctuation.special",
  }) do
    hl("@lsp.type." .. kind, { link = group })
  end
  -- Lo que puede cambiar en Rust (`mut`): solo subrayado, el color no se toca.
  for _, kind in ipairs({ "variable", "parameter" }) do
    hl("@lsp.typemod." .. kind .. ".mutable.rust", { underline = true, sp = c.fg_muted, cterm = { underline = true } })
  end
  -- `http.StatusOK`: solo gopls sabe que no es un campo.
  hl("@lsp.typemod.variable.readonly.go", { link = "@constant" })
  hl("LspInlayHint", { fg = c.fg_muted, bg = none, ctermfg = c.t.fg_muted, ctermbg = none })
  hl("LspCodeLens", { link = "LspInlayHint" })
  hl("LspReferenceText", { bg = c.raised, ctermbg = 236 })

  -- ─── Diagnostics ──────────────────────────────────────────
  hl("DiagnosticError", { fg = c.error, bg = none, bold = true, ctermfg = c.t.red, ctermbg = none })
  hl("DiagnosticWarn", { fg = c.warn, bg = none, ctermfg = c.t.yellow, ctermbg = none })
  hl("DiagnosticInfo", { fg = c.info, bg = none, ctermfg = c.t.blue, ctermbg = none })
  hl("DiagnosticHint", { fg = c.hint, bg = none, italic = true, ctermfg = c.t.teal, ctermbg = none })
  hl("DiagnosticOk", { fg = c.ok, bg = none, ctermfg = c.t.green, ctermbg = none })

  for _, s in ipairs({ "Error", "Warn", "Info", "Hint", "Ok" }) do
    hl("DiagnosticVirtualText" .. s, { link = "Diagnostic" .. s })
  end
  hl("DiagnosticUnderlineError", { undercurl = true, sp = c.error, cterm = { undercurl = true } })
  hl("DiagnosticUnderlineWarn", { undercurl = true, sp = c.warn, cterm = { undercurl = true } })
  hl("DiagnosticUnderlineInfo", { undercurl = true, sp = c.info, cterm = { undercurl = true } })
  hl("DiagnosticUnderlineHint", { undercurl = true, sp = c.hint, cterm = { undercurl = true } })
  -- Sin usar: conserva su color, para no parecer un comentario.
  hl("DiagnosticUnnecessary", { underdotted = true, sp = c.fg_muted, cterm = { underdotted = true } })
  hl("DiagnosticUnderlineOk", { undercurl = true, sp = c.ok, cterm = { undercurl = true } })

  hl("DiagnosticFloatingError", { link = "DiagnosticError" })
  hl("DiagnosticFloatingWarn", { link = "DiagnosticWarn" })
  hl("DiagnosticFloatingInfo", { link = "DiagnosticInfo" })
  hl("DiagnosticFloatingHint", { link = "DiagnosticHint" })
  hl("DiagnosticFloatingOk", { link = "DiagnosticOk" })

  hl("DiagnosticSignError", { fg = c.error, bg = none, bold = true, ctermfg = c.t.red, ctermbg = none })
  hl("DiagnosticSignWarn", { fg = c.warn, bg = none, ctermfg = c.t.yellow, ctermbg = none })
  hl("DiagnosticSignInfo", { fg = c.info, bg = none, ctermfg = c.t.blue, ctermbg = none })
  hl("DiagnosticSignHint", { fg = c.hint, bg = none, ctermfg = c.t.teal, ctermbg = none })
  hl("DiagnosticSignOk", { fg = c.ok, bg = none, ctermfg = c.t.green, ctermbg = none })

  -- ─── Diff / Git ───────────────────────────────────────────
  hl("DiffAdd", { fg = c.ok, bg = palette.blend(c.ok, 0.14), ctermfg = c.t.green, ctermbg = 22 })
  hl("DiffChange", { fg = c.yellow, bg = palette.blend(c.yellow, 0.14), ctermfg = c.t.yellow, ctermbg = 58 })
  hl("DiffDelete", { fg = c.error, bg = palette.blend(c.error, 0.14), ctermfg = c.t.red, ctermbg = 52 })
  hl("DiffText", { fg = c.teal, bg = palette.blend(c.teal, 0.14), bold = true, ctermfg = c.t.teal, ctermbg = 23 })

  hl("Added", { link = "DiffAdd" })
  hl("Changed", { link = "DiffChange" })
  hl("Removed", { link = "DiffDelete" })

  -- ─── Búsqueda ─────────────────────────────────────────────
  hl("IncSearch", { fg = c.black, bg = c.orange, bold = true, ctermfg = 16, ctermbg = c.t.orange })
  hl("Search", { fg = c.black, bg = c.yellow, bold = true, ctermfg = 16, ctermbg = c.t.yellow })
  hl("CurSearch", { fg = c.black, bg = c.red, bold = true, ctermfg = 16, ctermbg = c.t.red })
  hl("Substitute", { link = "Search" })

  -- ─── Spell ────────────────────────────────────────────────
  hl("SpellBad", { undercurl = true, sp = c.error, cterm = { undercurl = true } })
  hl("SpellCap", { undercurl = true, sp = c.warn, cterm = { undercurl = true } })
  hl("SpellLocal", { undercurl = true, sp = c.info, cterm = { undercurl = true } })
  hl("SpellRare", { undercurl = true, sp = c.magenta, cterm = { undercurl = true } })

  -- ─── LazyVim / plugins comunes ────────────────────────────
  hl("LazyButton", { fg = c.fg_dim, bg = c.surface, ctermfg = c.t.fg_dim, ctermbg = 234 })
  hl("LazyButtonActive", { fg = c.teal, bg = c.surface, bold = true, ctermfg = c.t.teal, ctermbg = 234 })
  hl("LazySpecial", { fg = c.blue, bg = none, ctermfg = c.t.blue, ctermbg = none })
  hl("LazyComment", { link = "Comment" })

  hl("TelescopeNormal", { link = "NormalFloat" })
  hl("TelescopeBorder", { link = "FloatBorder" })
  hl("TelescopeTitle", { link = "FloatTitle" })
  hl("TelescopeSelection", { fg = c.teal, bg = c.raised, bold = true, ctermfg = c.t.teal, ctermbg = 236 })
  hl("TelescopeMatching", { fg = c.orange, bold = true, ctermfg = c.t.orange, ctermbg = none })
  hl("TelescopePromptPrefix", { fg = c.teal, bold = true, ctermfg = c.t.teal, ctermbg = none })

  -- blink.cmp
  hl("BlinkCmpMenuBorder", { fg = c.border, bg = c.surface, ctermfg = c.t.border, ctermbg = 234 })
  hl("BlinkCmpDocBorder", { link = "FloatBorder" })
  hl("BlinkCmpDocSeparator", { link = "FloatBorder" })
  hl("BlinkCmpSignatureHelpBorder", { link = "FloatBorder" })
  hl("BlinkCmpLabelMatch", { fg = c.orange, bold = true, ctermfg = c.t.orange })
  hl("BlinkCmpLabelDeprecated", { fg = c.fg_muted, strikethrough = true, ctermfg = c.t.fg_muted })
  hl("BlinkCmpKind", { fg = c.fg_dim, ctermfg = c.t.fg_dim })

  for kind, color in pairs({
    Class = "type",
    Color = "cyan",
    Constant = "constant",
    Constructor = "type",
    Enum = "type",
    EnumMember = "constant",
    Event = "yellow",
    Field = "field",
    File = "blue",
    Folder = "blue",
    Function = "func",
    Interface = "type",
    Keyword = "keyword",
    Method = "func",
    Module = "module",
    Operator = "operator",
    Property = "field",
    Reference = "magenta",
    Snippet = "teal",
    Struct = "type",
    Text = "fg_dim",
    TypeParameter = "type",
    Unit = "green",
    Value = "constant",
    Variable = "variable",
  }) do
    hl("BlinkCmpKind" .. kind, { fg = c[color], ctermfg = c.t[color] })
  end

  hl("WhichKey", { fg = c.teal, bg = none, bold = true, ctermfg = c.t.teal, ctermbg = none })
  hl("WhichKeyGroup", { fg = c.blue, bg = none, bold = true, ctermfg = c.t.blue, ctermbg = none })
  hl("WhichKeySeparator", { fg = c.fg_muted, bg = none, ctermfg = c.t.fg_muted, ctermbg = none })
  hl("WhichKeyDesc", { fg = c.fg_dim, bg = none, ctermfg = c.t.fg_dim, ctermbg = none })
  hl("WhichKeyFloat", { link = "NormalFloat" })

  hl("GitSignsAdd", { fg = c.ok, bg = none, ctermfg = c.t.green, ctermbg = none })
  hl("GitSignsChange", { fg = c.warn, bg = none, ctermfg = c.t.yellow, ctermbg = none })
  hl("GitSignsDelete", { fg = c.error, bg = none, ctermfg = c.t.red, ctermbg = none })

  hl("NoiceCmdline", { fg = c.cyan, bg = none, bold = true, ctermfg = c.t.cyan, ctermbg = none })
  hl("NoiceCmdlineIcon", { fg = c.teal, bg = none, bold = true, ctermfg = c.t.teal, ctermbg = none })

  hl("MiniIndentscopeSymbol", { fg = c.line_nr, bg = none, ctermfg = c.t.line_nr, ctermbg = none })

  hl("WinBar", { fg = c.fg_dim, bg = none, ctermfg = c.t.fg_dim, ctermbg = none })
  hl("WinBarNC", { fg = c.fg_muted, bg = none, ctermfg = c.t.fg_muted, ctermbg = none })
  hl("QuickFixLine", { bg = c.raised, bold = true, ctermbg = 236 })

  -- snacks.nvim
  hl("SnacksIndent", { fg = c.guide, ctermfg = c.t.guide })
  hl("SnacksIndentScope", { fg = c.line_nr, ctermfg = c.t.line_nr })
  hl("SnacksPickerDir", { fg = c.fg_muted, ctermfg = c.t.fg_muted })
  hl("SnacksPickerMatch", { fg = c.orange, bold = true, ctermfg = c.t.orange })
  hl("SnacksPickerListCursorLine", { bg = c.raised, ctermbg = 236 })

  -- flash.nvim
  hl("FlashBackdrop", { fg = c.line_nr, ctermfg = c.t.line_nr })
  hl("FlashMatch", { fg = c.cyan, bg = c.selection, ctermfg = c.t.cyan, ctermbg = c.t.selection })
  hl("FlashCurrent", { link = "IncSearch" })
  hl("FlashLabel", { fg = c.black, bg = c.pink, bold = true, ctermfg = 16, ctermbg = c.t.pink })

  -- ─── Markdown ─────────────────────────────────────────────
  -- Un color por nivel, con el mismo tono muy tenue de fondo.
  for level, color in ipairs({ "blue", "magenta", "cyan", "green", "yellow", "orange" }) do
    hl("@markup.heading." .. level .. ".markdown", { fg = c[color], bold = true, ctermfg = c.t[color] })
    hl("RenderMarkdownH" .. level .. "Bg", { bg = palette.blend(c[color], 0.14), ctermbg = 235 })
  end
  hl("RenderMarkdownCode", { bg = c.surface, ctermbg = 234 })
  hl("RenderMarkdownCodeInline", { bg = c.raised, ctermbg = 236 })

  -- ─── Terminal integrada ───────────────────────────────────
  for i, color in ipairs({
    c.selection,
    c.red,
    c.green,
    c.yellow,
    c.blue,
    c.magenta,
    c.cyan,
    c.fg_dim,
    c.comment,
    c.red,
    c.green,
    c.yellow,
    c.blue,
    c.magenta,
    c.cyan,
    c.fg,
  }) do
    vim.g["terminal_color_" .. (i - 1)] = color
  end
end

return M
