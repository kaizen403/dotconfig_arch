-- Owlet Charcoal — Neovim colorscheme
-- Ported from ItsJonQ/owlet (VSCode) charcoal variant
-- Based on Night Owl palette with dark charcoal background

vim.cmd("hi clear")
if vim.fn.exists("syntax_on") then
  vim.cmd("syntax reset")
end
vim.g.colors_name = "owlet-charcoal"
vim.o.termguicolors = true
vim.o.background = "dark"

local c = {
  none = "NONE",
  bg = "#101010",
  bg_dark = "#0a0a0a",
  bg_darker = "#050505",
  bg_float = "#222222",
  bg_highlight = "#1a1a1a",
  bg_visual = "#2f2f2f",
  bg_search = "#3a3a3a",
  fg = "#d6deeb",
  fg_dim = "#7d7d7d",
  fg_dark = "#5d5d5d",
  fg_gutter = "#5d5d5d",
  comment = "#737373",
  cursor = "#d0d0d0",
  cursor_line = "#151515",
  border = "#222222",
  -- syntax
  red = "#EF5350",
  bright_red = "#ff5874",
  green = "#addb7b",
  bright_green = "#d9f5dd",
  yellow = "#ffcb8b",
  bright_yellow = "#ffeb95",
  blue = "#82AAFF",
  bright_blue = "#cdebf7",
  magenta = "#c792ea",
  cyan = "#80CBC4",
  bright_cyan = "#7fdbca",
  orange = "#F78C6C",
  gold = "#ecc48d",
  soft_blue = "#78ccf0",
  soft_magenta = "#c789d6",
  pink = "#ff869a",
  teal = "#4ec9b0",
  white = "#ffffff",
  -- diagnostics
  error = "#EF5350",
  warning = "#b39554",
  info = "#82AAFF",
  hint = "#80CBC4",
  -- git
  git_add = "#addb7b",
  git_change = "#ecc48d",
  git_delete = "#EF5350",
  -- diff
  diff_add_bg = "#1d2119",
  diff_change_bg = "#221f1a",
  diff_delete_bg = "#2d1818",
  diff_text_bg = "#322c23",
}

local hl = function(group, opts)
  vim.api.nvim_set_hl(0, group, opts)
end

-- ╭──────────────────────────────────────────╮
-- │               Editor UI                  │
-- ╰──────────────────────────────────────────╯

hl("Normal", { fg = c.fg, bg = c.bg })
hl("NormalNC", { fg = c.fg, bg = c.bg })
hl("NormalFloat", { fg = c.fg, bg = c.bg_float })
hl("FloatBorder", { fg = c.fg_dark, bg = c.bg_float })
hl("FloatTitle", { fg = c.blue, bg = c.bg_float, bold = true })
hl("Cursor", { fg = c.bg, bg = c.cursor })
hl("lCursor", { link = "Cursor" })
hl("CursorIM", { link = "Cursor" })
hl("TermCursor", { fg = c.bg, bg = c.cursor })
hl("TermCursorNC", { fg = c.bg, bg = c.fg_dim })
hl("CursorLine", { bg = c.cursor_line })
hl("CursorColumn", { bg = c.cursor_line })
hl("ColorColumn", { bg = c.bg_highlight })
hl("LineNr", { fg = c.fg_gutter })
hl("CursorLineNr", { fg = c.cursor, bold = true })
hl("SignColumn", { fg = c.fg_gutter, bg = c.bg })
hl("FoldColumn", { fg = c.fg_dark, bg = c.bg })
hl("Folded", { fg = c.fg_dim, bg = c.bg_highlight })
hl("Visual", { bg = c.bg_visual })
hl("VisualNOS", { bg = c.bg_visual })
hl("Search", { fg = c.white, bg = "#3a5070" })
hl("IncSearch", { fg = c.bg, bg = c.orange })
hl("CurSearch", { fg = c.bg, bg = c.orange })
hl("Substitute", { fg = c.bg, bg = c.bright_red })
hl("MatchParen", { fg = c.bright_yellow, bold = true, underline = true })
hl("ModeMsg", { fg = c.fg, bold = true })
hl("MoreMsg", { fg = c.blue })
hl("MsgArea", { fg = c.fg })
hl("MsgSeparator", { fg = c.fg_dark, bg = c.bg })
hl("ErrorMsg", { fg = c.error })
hl("WarningMsg", { fg = c.warning })
hl("Question", { fg = c.blue })
hl("QuickFixLine", { bg = c.bg_visual, bold = true })
hl("SpecialKey", { fg = c.fg_dark })
hl("NonText", { fg = "#2a2a2a" })
hl("EndOfBuffer", { fg = "#1a1a1a" })
hl("Whitespace", { fg = "#2a2a2a" })
hl("WinSeparator", { fg = c.border })
hl("VertSplit", { fg = c.border })
hl("Title", { fg = c.blue, bold = true })
hl("Directory", { fg = c.blue })
hl("Conceal", { fg = c.fg_dim })
hl("SpellBad", { sp = c.error, undercurl = true })
hl("SpellCap", { sp = c.warning, undercurl = true })
hl("SpellLocal", { sp = c.info, undercurl = true })
hl("SpellRare", { sp = c.hint, undercurl = true })
hl("WildMenu", { fg = c.bg, bg = c.blue })
hl("WinBar", { fg = c.fg_dim, bg = c.bg })
hl("WinBarNC", { fg = c.fg_dark, bg = c.bg })

-- Popup menu
hl("Pmenu", { fg = c.fg, bg = c.bg_float })
hl("PmenuSel", { fg = c.white, bg = "#3a3a3a" })
hl("PmenuSbar", { bg = "#2a2a2a" })
hl("PmenuThumb", { bg = c.fg_dark })
hl("PmenuKind", { fg = c.magenta, bg = c.bg_float })
hl("PmenuKindSel", { fg = c.magenta, bg = "#3a3a3a" })
hl("PmenuExtra", { fg = c.fg_dim, bg = c.bg_float })
hl("PmenuExtraSel", { fg = c.fg_dim, bg = "#3a3a3a" })

-- Tabline
hl("TabLine", { fg = c.fg_dim, bg = c.bg_dark })
hl("TabLineFill", { bg = c.bg_dark })
hl("TabLineSel", { fg = c.fg, bg = c.bg })

-- Statusline
hl("StatusLine", { fg = c.fg_dim, bg = c.bg_dark })
hl("StatusLineNC", { fg = c.fg_dark, bg = c.bg_dark })

-- ╭──────────────────────────────────────────╮
-- │           Standard Syntax                │
-- ╰──────────────────────────────────────────╯

hl("Comment", { fg = c.comment, italic = true })
hl("Constant", { fg = c.blue })
hl("String", { fg = c.gold })
hl("Character", { fg = c.gold })
hl("Number", { fg = c.orange })
hl("Float", { fg = c.orange })
hl("Boolean", { fg = c.bright_red })
hl("Identifier", { fg = c.green })
hl("Function", { fg = c.blue })
hl("Statement", { fg = c.magenta })
hl("Conditional", { fg = c.magenta })
hl("Repeat", { fg = c.magenta })
hl("Label", { fg = c.magenta })
hl("Operator", { fg = c.soft_blue })
hl("Keyword", { fg = c.magenta, italic = true })
hl("Exception", { fg = c.magenta })
hl("PreProc", { fg = c.magenta })
hl("Include", { fg = c.magenta })
hl("Define", { fg = c.magenta })
hl("Macro", { fg = c.magenta })
hl("PreCondit", { fg = c.magenta })
hl("Type", { fg = c.yellow })
hl("StorageClass", { fg = c.magenta })
hl("Structure", { fg = c.yellow })
hl("Typedef", { fg = c.yellow })
hl("Special", { fg = c.soft_blue })
hl("SpecialChar", { fg = c.bright_green })
hl("Tag", { fg = c.blue })
hl("Delimiter", { fg = c.fg })
hl("SpecialComment", { fg = c.comment, italic = true })
hl("Debug", { fg = c.orange })
hl("Underlined", { fg = c.pink, underline = true })
hl("Ignore", { fg = c.fg_dark })
hl("Error", { fg = c.error })
hl("Todo", { fg = c.bg, bg = c.yellow, bold = true })
hl("Added", { fg = c.git_add })
hl("Changed", { fg = c.git_change })
hl("Removed", { fg = c.git_delete })

-- ╭──────────────────────────────────────────╮
-- │           Treesitter                     │
-- ╰──────────────────────────────────────────╯

-- Comments
hl("@comment", { fg = c.comment, italic = true })
hl("@comment.documentation", { fg = "#8a8a8a", italic = true })
hl("@comment.todo", { fg = c.bg, bg = c.yellow, bold = true })
hl("@comment.error", { fg = c.bg, bg = c.red, bold = true })
hl("@comment.warning", { fg = c.bg, bg = c.warning, bold = true })
hl("@comment.note", { fg = c.bg, bg = c.info, bold = true })

-- Constants & Literals
hl("@constant", { fg = c.blue })
hl("@constant.builtin", { fg = c.blue })
hl("@constant.macro", { fg = c.blue })
hl("@string", { fg = c.gold })
hl("@string.documentation", { fg = c.gold })
hl("@string.escape", { fg = c.bright_green })
hl("@string.regex", { fg = c.bright_cyan })
hl("@string.special", { fg = c.bright_green })
hl("@character", { fg = c.gold })
hl("@character.special", { fg = c.bright_green })
hl("@number", { fg = c.orange })
hl("@number.float", { fg = c.orange })
hl("@boolean", { fg = c.bright_red })

-- Functions
hl("@function", { fg = c.blue })
hl("@function.builtin", { fg = c.green })
hl("@function.call", { fg = c.blue })
hl("@function.macro", { fg = c.blue })
hl("@function.method", { fg = c.blue })
hl("@function.method.call", { fg = c.blue })

-- Keywords
hl("@keyword", { fg = c.magenta, italic = true })
hl("@keyword.conditional", { fg = c.magenta })
hl("@keyword.coroutine", { fg = c.magenta, italic = true })
hl("@keyword.debug", { fg = c.orange })
hl("@keyword.directive", { fg = c.magenta })
hl("@keyword.exception", { fg = c.magenta })
hl("@keyword.function", { fg = c.magenta, italic = true })
hl("@keyword.import", { fg = c.soft_blue })
hl("@keyword.operator", { fg = c.soft_blue })
hl("@keyword.repeat", { fg = c.magenta })
hl("@keyword.return", { fg = c.magenta, italic = true })
hl("@keyword.storage", { fg = c.magenta })
hl("@keyword.type", { fg = c.magenta })

-- Types
hl("@type", { fg = c.yellow })
hl("@type.builtin", { fg = c.teal })
hl("@type.definition", { fg = c.yellow })
hl("@type.qualifier", { fg = c.magenta })

-- Variables
hl("@variable", { fg = c.green })
hl("@variable.builtin", { fg = c.soft_blue })
hl("@variable.member", { fg = c.green })
hl("@variable.parameter", { fg = "#dbdbdb" })
hl("@variable.parameter.builtin", { fg = "#dbdbdb" })

-- Identifiers
hl("@module", { fg = c.fg })
hl("@module.builtin", { fg = c.soft_blue })
hl("@label", { fg = c.magenta })
hl("@property", { fg = c.green })
hl("@attribute", { fg = c.soft_blue })
hl("@attribute.builtin", { fg = c.soft_blue })
hl("@constructor", { fg = c.yellow })
hl("@namespace", { fg = c.fg })

-- Punctuation
hl("@punctuation.bracket", { fg = c.fg })
hl("@punctuation.delimiter", { fg = c.fg_dim })
hl("@punctuation.special", { fg = c.soft_blue })

-- Markup
hl("@markup.heading", { fg = c.blue, bold = true })
hl("@markup.heading.1", { fg = c.blue, bold = true })
hl("@markup.heading.2", { fg = c.yellow, bold = true })
hl("@markup.heading.3", { fg = c.magenta, bold = true })
hl("@markup.heading.4", { fg = c.cyan, bold = true })
hl("@markup.heading.5", { fg = c.orange, bold = true })
hl("@markup.heading.6", { fg = c.green, bold = true })
hl("@markup.strong", { fg = c.green, bold = true })
hl("@markup.italic", { fg = c.magenta, italic = true })
hl("@markup.strikethrough", { fg = c.fg_dim, strikethrough = true })
hl("@markup.underline", { underline = true })
hl("@markup.link", { fg = c.pink, underline = true })
hl("@markup.link.label", { fg = c.soft_blue })
hl("@markup.link.url", { fg = c.pink, underline = true })
hl("@markup.raw", { fg = c.bright_cyan })
hl("@markup.raw.block", { fg = c.fg })
hl("@markup.list", { fg = c.soft_blue })
hl("@markup.list.checked", { fg = c.green })
hl("@markup.list.unchecked", { fg = c.fg_dim })
hl("@markup.math", { fg = c.orange })
hl("@markup.quote", { fg = c.fg_dim, italic = true })

-- Tags (HTML/JSX)
hl("@tag", { fg = c.blue })
hl("@tag.attribute", { fg = c.soft_blue, italic = true })
hl("@tag.builtin", { fg = c.blue })
hl("@tag.delimiter", { fg = "#6b7076" })

-- ╭──────────────────────────────────────────╮
-- │           LSP Semantic Tokens            │
-- ╰──────────────────────────────────────────╯

hl("@lsp.type.boolean", { link = "@boolean" })
hl("@lsp.type.builtinType", { link = "@type.builtin" })
hl("@lsp.type.class", { fg = c.yellow })
hl("@lsp.type.comment", { link = "@comment" })
hl("@lsp.type.decorator", { fg = c.soft_blue })
hl("@lsp.type.enum", { fg = c.yellow })
hl("@lsp.type.enumMember", { fg = c.blue })
hl("@lsp.type.function", { link = "@function" })
hl("@lsp.type.interface", { fg = c.teal })
hl("@lsp.type.keyword", { link = "@keyword" })
hl("@lsp.type.macro", { link = "@function.macro" })
hl("@lsp.type.method", { link = "@function.method" })
hl("@lsp.type.namespace", { fg = c.fg })
hl("@lsp.type.number", { link = "@number" })
hl("@lsp.type.operator", { link = "@operator" })
hl("@lsp.type.parameter", { fg = "#dbdbdb" })
hl("@lsp.type.property", { link = "@property" })
hl("@lsp.type.selfKeyword", { fg = c.soft_blue })
hl("@lsp.type.selfTypeKeyword", { fg = c.soft_blue })
hl("@lsp.type.string", { link = "@string" })
hl("@lsp.type.struct", { fg = c.yellow })
hl("@lsp.type.type", { link = "@type" })
hl("@lsp.type.typeAlias", { fg = c.yellow })
hl("@lsp.type.typeParameter", { fg = c.yellow })
hl("@lsp.type.unresolvedReference", { sp = c.error, undercurl = true })
hl("@lsp.type.variable", { link = "@variable" })
hl("@lsp.typemod.class.defaultLibrary", { fg = c.teal })
hl("@lsp.typemod.function.defaultLibrary", { link = "@function.builtin" })
hl("@lsp.typemod.operator.injected", { link = "@operator" })
hl("@lsp.typemod.string.injected", { link = "@string" })
hl("@lsp.typemod.variable.defaultLibrary", { link = "@variable.builtin" })
hl("@lsp.typemod.variable.injected", { link = "@variable" })
hl("@lsp.typemod.variable.readonly", { fg = c.blue })
hl("@lsp.typemod.variable.static", { fg = c.blue })

-- ╭──────────────────────────────────────────╮
-- │           Diagnostics                    │
-- ╰──────────────────────────────────────────╯

hl("DiagnosticError", { fg = c.error })
hl("DiagnosticWarn", { fg = c.warning })
hl("DiagnosticInfo", { fg = c.info })
hl("DiagnosticHint", { fg = c.hint })
hl("DiagnosticOk", { fg = c.green })
hl("DiagnosticVirtualTextError", { fg = c.error, bg = "#1f1414" })
hl("DiagnosticVirtualTextWarn", { fg = c.warning, bg = "#1c1914" })
hl("DiagnosticVirtualTextInfo", { fg = c.info, bg = "#141a22" })
hl("DiagnosticVirtualTextHint", { fg = c.hint, bg = "#141e1c" })
hl("DiagnosticUnderlineError", { sp = c.error, undercurl = true })
hl("DiagnosticUnderlineWarn", { sp = c.warning, undercurl = true })
hl("DiagnosticUnderlineInfo", { sp = c.info, undercurl = true })
hl("DiagnosticUnderlineHint", { sp = c.hint, undercurl = true })
hl("DiagnosticFloatingError", { fg = c.error })
hl("DiagnosticFloatingWarn", { fg = c.warning })
hl("DiagnosticFloatingInfo", { fg = c.info })
hl("DiagnosticFloatingHint", { fg = c.hint })
hl("DiagnosticSignError", { fg = c.error })
hl("DiagnosticSignWarn", { fg = c.warning })
hl("DiagnosticSignInfo", { fg = c.info })
hl("DiagnosticSignHint", { fg = c.hint })

-- ╭──────────────────────────────────────────╮
-- │           Diff                           │
-- ╰──────────────────────────────────────────╯

hl("DiffAdd", { bg = c.diff_add_bg })
hl("DiffChange", { bg = c.diff_change_bg })
hl("DiffDelete", { bg = c.diff_delete_bg })
hl("DiffText", { bg = c.diff_text_bg })

-- ╭──────────────────────────────────────────╮
-- │           Git Signs                      │
-- ╰──────────────────────────────────────────╯

hl("GitSignsAdd", { fg = c.git_add })
hl("GitSignsChange", { fg = c.git_change })
hl("GitSignsDelete", { fg = c.git_delete })
hl("GitSignsAddNr", { fg = c.git_add })
hl("GitSignsChangeNr", { fg = c.git_change })
hl("GitSignsDeleteNr", { fg = c.git_delete })
hl("GitSignsAddLn", { bg = c.diff_add_bg })
hl("GitSignsChangeLn", { bg = c.diff_change_bg })
hl("GitSignsDeleteLn", { bg = c.diff_delete_bg })
hl("GitSignsCurrentLineBlame", { fg = "#4a4a4a", italic = true })

-- ╭──────────────────────────────────────────╮
-- │           Telescope                      │
-- ╰──────────────────────────────────────────╯

hl("TelescopeNormal", { fg = c.fg, bg = c.bg_float })
hl("TelescopeBorder", { fg = c.border, bg = c.bg_float })
hl("TelescopeTitle", { fg = c.blue, bold = true })
hl("TelescopePromptNormal", { fg = c.fg, bg = "#1a1a1a" })
hl("TelescopePromptBorder", { fg = "#1a1a1a", bg = "#1a1a1a" })
hl("TelescopePromptTitle", { fg = c.orange, bg = "#1a1a1a", bold = true })
hl("TelescopePromptPrefix", { fg = c.blue, bg = "#1a1a1a" })
hl("TelescopePromptCounter", { fg = c.fg_dim })
hl("TelescopeResultsNormal", { fg = c.fg, bg = c.bg_float })
hl("TelescopeResultsBorder", { fg = c.bg_float, bg = c.bg_float })
hl("TelescopeResultsTitle", { fg = c.bg_float, bg = c.bg_float })
hl("TelescopePreviewNormal", { fg = c.fg, bg = c.bg })
hl("TelescopePreviewBorder", { fg = c.bg, bg = c.bg })
hl("TelescopePreviewTitle", { fg = c.green, bg = c.bg, bold = true })
hl("TelescopeSelection", { fg = c.fg, bg = c.bg_visual })
hl("TelescopeSelectionCaret", { fg = c.blue })
hl("TelescopeMultiSelection", { fg = c.magenta })
hl("TelescopeMultiIcon", { fg = c.magenta })
hl("TelescopeMatching", { fg = c.orange, bold = true })

-- ╭──────────────────────────────────────────╮
-- │           Lazy.nvim                      │
-- ╰──────────────────────────────────────────╯

hl("LazyNormal", { fg = c.fg, bg = c.bg_float })
hl("LazyButton", { fg = c.fg_dim, bg = "#1a1a1a" })
hl("LazyButtonActive", { fg = c.fg, bg = c.bg_visual, bold = true })
hl("LazyH1", { fg = c.bg, bg = c.blue, bold = true })
hl("LazyH2", { fg = c.blue, bold = true })
hl("LazyComment", { fg = c.comment })
hl("LazyDimmed", { fg = c.fg_dark })
hl("LazyProp", { fg = c.green })
hl("LazyValue", { fg = c.gold })
hl("LazyReasonPlugin", { fg = c.magenta })
hl("LazyReasonEvent", { fg = c.orange })
hl("LazyReasonKeys", { fg = c.cyan })
hl("LazyReasonCmd", { fg = c.blue })
hl("LazyReasonFt", { fg = c.yellow })
hl("LazyReasonStart", { fg = c.bright_red })
hl("LazySpecial", { fg = c.soft_blue })
hl("LazyProgressDone", { fg = c.green })
hl("LazyProgressTodo", { fg = c.fg_dark })

-- ╭──────────────────────────────────────────╮
-- │           Trouble                        │
-- ╰──────────────────────────────────────────╯

hl("TroubleNormal", { fg = c.fg, bg = c.bg_float })
hl("TroubleNormalNC", { fg = c.fg, bg = c.bg_float })
hl("TroubleText", { fg = c.fg })
hl("TroubleCount", { fg = c.magenta, bg = c.bg_visual })
hl("TroubleIndent", { fg = c.fg_dark })

-- ╭──────────────────────────────────────────╮
-- │           nvim-cmp                       │
-- ╰──────────────────────────────────────────╯

hl("CmpItemAbbr", { fg = c.fg })
hl("CmpItemAbbrDeprecated", { fg = c.fg_dark, strikethrough = true })
hl("CmpItemAbbrMatch", { fg = c.blue, bold = true })
hl("CmpItemAbbrMatchFuzzy", { fg = c.blue, bold = true })
hl("CmpItemMenu", { fg = c.fg_dim })
hl("CmpItemKindDefault", { fg = c.fg_dim })
hl("CmpItemKindText", { fg = c.fg })
hl("CmpItemKindMethod", { fg = c.blue })
hl("CmpItemKindFunction", { fg = c.blue })
hl("CmpItemKindConstructor", { fg = c.yellow })
hl("CmpItemKindField", { fg = c.green })
hl("CmpItemKindVariable", { fg = c.green })
hl("CmpItemKindClass", { fg = c.yellow })
hl("CmpItemKindInterface", { fg = c.teal })
hl("CmpItemKindModule", { fg = c.fg })
hl("CmpItemKindProperty", { fg = c.green })
hl("CmpItemKindUnit", { fg = c.orange })
hl("CmpItemKindValue", { fg = c.orange })
hl("CmpItemKindEnum", { fg = c.yellow })
hl("CmpItemKindKeyword", { fg = c.magenta })
hl("CmpItemKindSnippet", { fg = c.bright_cyan })
hl("CmpItemKindColor", { fg = c.pink })
hl("CmpItemKindFile", { fg = c.fg })
hl("CmpItemKindReference", { fg = c.fg })
hl("CmpItemKindFolder", { fg = c.blue })
hl("CmpItemKindEnumMember", { fg = c.blue })
hl("CmpItemKindConstant", { fg = c.blue })
hl("CmpItemKindStruct", { fg = c.yellow })
hl("CmpItemKindEvent", { fg = c.orange })
hl("CmpItemKindOperator", { fg = c.soft_blue })
hl("CmpItemKindTypeParameter", { fg = c.yellow })
hl("CmpItemKindCopilot", { fg = c.teal })

-- ╭──────────────────────────────────────────╮
-- │           Which-Key                      │
-- ╰──────────────────────────────────────────╯

hl("WhichKey", { fg = c.blue })
hl("WhichKeyGroup", { fg = c.magenta })
hl("WhichKeySeparator", { fg = c.fg_dark })
hl("WhichKeyDesc", { fg = c.fg })
hl("WhichKeyFloat", { bg = c.bg_float })
hl("WhichKeyBorder", { fg = c.border })
hl("WhichKeyValue", { fg = c.fg_dim })

-- ╭──────────────────────────────────────────╮
-- │           Indent Blankline               │
-- ╰──────────────────────────────────────────╯

hl("IblIndent", { fg = "#1e1e1e" })
hl("IblScope", { fg = "#3a3a3a" })
hl("IndentBlanklineChar", { fg = "#1e1e1e" })
hl("IndentBlanklineContextChar", { fg = "#3a3a3a" })

-- ╭──────────────────────────────────────────╮
-- │           Mini                           │
-- ╰──────────────────────────────────────────╯

hl("MiniIndentscopeSymbol", { fg = c.fg_dark })
hl("MiniCursorword", { bg = "#252525" })
hl("MiniCursorwordCurrent", { bg = "#252525" })
hl("MiniStatuslineFilename", { fg = c.fg_dim, bg = c.bg_dark })
hl("MiniStatuslineDevinfo", { fg = c.fg_dim, bg = "#1a1a1a" })
hl("MiniStatuslineFileinfo", { fg = c.fg_dim, bg = "#1a1a1a" })
hl("MiniStatuslineInactive", { fg = c.fg_dark, bg = c.bg_dark })
hl("MiniStatuslineModeNormal", { fg = c.bg, bg = c.blue, bold = true })
hl("MiniStatuslineModeInsert", { fg = c.bg, bg = c.green, bold = true })
hl("MiniStatuslineModeVisual", { fg = c.bg, bg = c.magenta, bold = true })
hl("MiniStatuslineModeReplace", { fg = c.bg, bg = c.red, bold = true })
hl("MiniStatuslineModeCommand", { fg = c.bg, bg = c.orange, bold = true })

-- ╭──────────────────────────────────────────╮
-- │           Noice / Notify                 │
-- ╰──────────────────────────────────────────╯

hl("NoiceCmdlinePopup", { fg = c.fg, bg = c.bg_float })
hl("NoiceCmdlinePopupBorder", { fg = c.border })
hl("NoiceCmdlineIcon", { fg = c.blue })
hl("NoiceConfirm", { fg = c.fg, bg = c.bg_float })
hl("NoiceConfirmBorder", { fg = c.border })
hl("NotifyERRORBorder", { fg = "#5a2020" })
hl("NotifyERRORIcon", { fg = c.error })
hl("NotifyERRORTitle", { fg = c.error })
hl("NotifyERRORBody", { fg = c.fg })
hl("NotifyWARNBorder", { fg = "#5a4a20" })
hl("NotifyWARNIcon", { fg = c.warning })
hl("NotifyWARNTitle", { fg = c.warning })
hl("NotifyWARNBody", { fg = c.fg })
hl("NotifyINFOBorder", { fg = "#203a5a" })
hl("NotifyINFOIcon", { fg = c.info })
hl("NotifyINFOTitle", { fg = c.info })
hl("NotifyINFOBody", { fg = c.fg })

-- ╭──────────────────────────────────────────╮
-- │           Neo-tree / Oil                 │
-- ╰──────────────────────────────────────────╯

hl("NeoTreeNormal", { fg = c.fg, bg = c.bg_dark })
hl("NeoTreeNormalNC", { fg = c.fg, bg = c.bg_dark })
hl("NeoTreeDirectoryName", { fg = c.blue })
hl("NeoTreeDirectoryIcon", { fg = c.blue })
hl("NeoTreeFileName", { fg = c.fg })
hl("NeoTreeFileIcon", { fg = c.fg_dim })
hl("NeoTreeRootName", { fg = c.blue, bold = true })
hl("NeoTreeGitAdded", { fg = c.git_add })
hl("NeoTreeGitConflict", { fg = c.orange })
hl("NeoTreeGitDeleted", { fg = c.git_delete })
hl("NeoTreeGitModified", { fg = c.git_change })
hl("NeoTreeGitUntracked", { fg = c.fg_dim })
hl("NeoTreeIndentMarker", { fg = "#1e1e1e" })
hl("NeoTreeTitleBar", { fg = c.bg, bg = c.blue })
hl("NeoTreeFloatBorder", { fg = c.border, bg = c.bg_dark })
hl("NeoTreeWinSeparator", { fg = c.bg_dark, bg = c.bg_dark })
hl("NeoTreeCursorLine", { bg = "#1a1a1a" })

-- Oil
hl("OilDir", { fg = c.blue, bold = true })
hl("OilDirIcon", { fg = c.blue })
hl("OilFile", { fg = c.fg })
hl("OilCreate", { fg = c.git_add })
hl("OilDelete", { fg = c.git_delete })
hl("OilMove", { fg = c.git_change })
hl("OilCopy", { fg = c.info })

-- ╭──────────────────────────────────────────╮
-- │           Dashboard / Alpha              │
-- ╰──────────────────────────────────────────╯

hl("DashboardHeader", { fg = c.blue })
hl("DashboardFooter", { fg = c.fg_dark, italic = true })
hl("DashboardDesc", { fg = c.fg_dim })
hl("DashboardKey", { fg = c.orange })
hl("DashboardIcon", { fg = c.blue })
hl("DashboardShortCut", { fg = c.magenta })

-- ╭──────────────────────────────────────────╮
-- │           Satellite / Scrollbar          │
-- ╰──────────────────────────────────────────╯

hl("SatelliteBar", { bg = "#2a2a2a" })
hl("SatelliteCursor", { fg = c.cursor })
hl("SatelliteMark", { fg = c.blue })

-- ╭──────────────────────────────────────────╮
-- │           Avante                         │
-- ╰──────────────────────────────────────────╯

hl("AvanteTitle", { fg = c.bg, bg = c.blue, bold = true })
hl("AvanteReversedTitle", { fg = c.blue })
hl("AvanteSubtitle", { fg = c.bg, bg = c.magenta })
hl("AvanteReversedSubtitle", { fg = c.magenta })
hl("AvanteThirdTitle", { fg = c.bg, bg = c.green })
hl("AvanteReversedThirdTitle", { fg = c.green })

-- ╭──────────────────────────────────────────╮
-- │           Misc Plugins                   │
-- ╰──────────────────────────────────────────╯

-- todo-comments
hl("TodoBgFIX", { fg = c.bg, bg = c.red, bold = true })
hl("TodoBgHACK", { fg = c.bg, bg = c.warning, bold = true })
hl("TodoBgNOTE", { fg = c.bg, bg = c.hint, bold = true })
hl("TodoBgPERF", { fg = c.bg, bg = c.magenta, bold = true })
hl("TodoBgTODO", { fg = c.bg, bg = c.info, bold = true })
hl("TodoBgWARN", { fg = c.bg, bg = c.warning, bold = true })
hl("TodoFgFIX", { fg = c.red })
hl("TodoFgHACK", { fg = c.warning })
hl("TodoFgNOTE", { fg = c.hint })
hl("TodoFgPERF", { fg = c.magenta })
hl("TodoFgTODO", { fg = c.info })
hl("TodoFgWARN", { fg = c.warning })

-- Harpoon
hl("HarpoonWindow", { fg = c.fg, bg = c.bg_float })
hl("HarpoonBorder", { fg = c.border, bg = c.bg_float })

-- Zen mode / Twilight
hl("TwilightDimmed", { fg = "#4a4a4a" })
hl("ZenBg", { fg = c.fg, bg = c.bg })

-- Illuminate
hl("IlluminatedWordText", { bg = "#252525" })
hl("IlluminatedWordRead", { bg = "#252525" })
hl("IlluminatedWordWrite", { bg = "#2a2520" })

-- Flash
hl("FlashLabel", { fg = c.bg, bg = c.orange, bold = true })
hl("FlashBackdrop", { fg = "#4a4a4a" })
hl("FlashMatch", { fg = c.fg, bg = c.bg_visual })
hl("FlashCurrent", { fg = c.fg, bg = "#3a3a3a" })

-- Navic / Breadcrumbs
hl("NavicText", { fg = c.fg_dim })
hl("NavicSeparator", { fg = c.fg_dark })
hl("NavicIconsFile", { fg = c.fg })
hl("NavicIconsModule", { fg = c.fg })
hl("NavicIconsNamespace", { fg = c.fg })
hl("NavicIconsClass", { fg = c.yellow })
hl("NavicIconsMethod", { fg = c.blue })
hl("NavicIconsProperty", { fg = c.green })
hl("NavicIconsFunction", { fg = c.blue })
hl("NavicIconsVariable", { fg = c.green })
hl("NavicIconsConstant", { fg = c.blue })
hl("NavicIconsString", { fg = c.gold })
hl("NavicIconsNumber", { fg = c.orange })
hl("NavicIconsBoolean", { fg = c.bright_red })
hl("NavicIconsArray", { fg = c.bright_blue })
hl("NavicIconsObject", { fg = c.yellow })
hl("NavicIconsKey", { fg = c.magenta })
hl("NavicIconsKeyword", { fg = c.magenta })
hl("NavicIconsEnum", { fg = c.yellow })
hl("NavicIconsEnumMember", { fg = c.blue })
hl("NavicIconsStruct", { fg = c.yellow })
hl("NavicIconsEvent", { fg = c.orange })
hl("NavicIconsOperator", { fg = c.soft_blue })
hl("NavicIconsTypeParameter", { fg = c.yellow })

-- Markview
hl("MarkviewHeading1", { fg = c.blue, bold = true })
hl("MarkviewHeading2", { fg = c.yellow, bold = true })
hl("MarkviewHeading3", { fg = c.magenta, bold = true })
hl("MarkviewHeading4", { fg = c.cyan, bold = true })
hl("MarkviewHeading5", { fg = c.orange, bold = true })
hl("MarkviewHeading6", { fg = c.green, bold = true })
hl("MarkviewCode", { bg = "#1a1a1a" })
hl("MarkviewInlineCode", { fg = c.bright_cyan, bg = "#1a1a1a" })
