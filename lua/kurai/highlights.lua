local p = require("kurai.palette")
local b = p.base
local s = p.syntax
local u = p.ui

local M = {}

M.groups = {
    Normal                      = { fg = b.fg_default, bg = b.bg_deep },
    NormalFloat                 = { fg = b.fg_default, bg = b.bg_surface },
    NormalNC                    = { fg = b.fg_muted, bg = b.bg_deep },

    Cursor                      = { fg = b.bg_deep, bg = b.fg_default },
    CursorLine                  = { bg = b.bg_surface },
    CursorLineNr                = { fg = s.yellow, bold = true },
    ColorColumn                 = { bg = b.bg_surface },

    LineNr                      = { fg = b.border },
    SignColumn                  = { bg = b.bg_deep },
    FoldColumn                  = { fg = b.fg_muted, bg = b.bg_deep },
    Folded                      = { fg = b.fg_muted, bg = b.bg_surface },

    StatusLine                  = { fg = b.fg_default, bg = b.bg_surface },
    StatusLineNC                = { fg = b.fg_muted, bg = b.bg_surface },
    TabLine                     = { fg = b.fg_muted, bg = b.bg_surface },
    TabLineFill                 = { bg = b.bg_deep },
    TabLineSel                  = { fg = b.fg_default, bg = b.bg_elevated },

    VertSplit                   = { fg = b.border },
    WinSeparator                = { fg = b.border },

    Pmenu                       = { fg = b.fg_default, bg = b.bg_surface },
    PmenuSel                    = { fg = b.fg_default, bg = b.bg_elevated, bold = true },
    PmenuSbar                   = { bg = b.bg_elevated },
    PmenuThumb                  = { bg = b.fg_muted },

    Search                      = { fg = b.bg_deep, bg = s.yellow },
    IncSearch                   = { fg = b.bg_deep, bg = s.orange },
    CurSearch                   = { fg = b.bg_deep, bg = s.orange },

    Visual                      = { bg = b.bg_elevated },
    VisualNOS                   = { bg = b.bg_elevated },

    MatchParen                  = { fg = s.yellow, bold = true },

    NonText                     = { fg = b.border },
    SpecialKey                  = { fg = b.border },
    Whitespace                  = { fg = b.border },
    EndOfBuffer                 = { fg = b.bg_deep },

    Title                       = { fg = s.blue, bold = true },
    Directory                   = { fg = s.blue },

    ErrorMsg                    = { fg = u.error },
    WarningMsg                  = { fg = u.warning },
    MoreMsg                     = { fg = s.green },
    ModeMsg                     = { fg = b.fg_default },
    Question                    = { fg = s.green },

    WildMenu                    = { fg = b.fg_default, bg = b.bg_elevated },
    QuickFixLine                = { bg = b.bg_elevated },

    SpellBad                    = { undercurl = true, sp = u.error },
    SpellCap                    = { undercurl = true, sp = u.warning },
    SpellRare                   = { undercurl = true, sp = s.cyan },
    SpellLocal                  = { undercurl = true, sp = s.blue },

    DiffAdd                     = { fg = s.green, bg = "#0D2818" },
    DiffChange                  = { fg = s.yellow, bg = "#2B2000" },
    DiffDelete                  = { fg = u.error, bg = "#2B0C0E" },
    DiffText                    = { fg = s.yellow, bg = "#2B2000", bold = true },

    Comment                     = { fg = b.fg_muted, italic = true },
    Constant                    = { fg = s.sky },
    String                      = { fg = s.green },
    Character                   = { fg = s.green },
    Number                      = { fg = s.orange },
    Boolean                     = { fg = s.orange },
    Float                       = { fg = s.orange },

    Identifier                  = { fg = b.fg_default },
    Function                    = { fg = s.blue },

    Statement                   = { fg = s.purple },
    Conditional                 = { fg = s.purple },
    Repeat                      = { fg = s.purple },
    Label                       = { fg = s.purple },
    Operator                    = { fg = b.fg_default },
    Keyword                     = { fg = s.purple },
    Exception                   = { fg = s.purple },

    PreProc                     = { fg = s.cyan },
    Include                     = { fg = s.cyan },
    Define                      = { fg = s.cyan },
    Macro                       = { fg = s.cyan },
    PreCondit                   = { fg = s.cyan },

    Type                        = { fg = s.yellow },
    StorageClass                = { fg = s.yellow },
    Structure                   = { fg = s.yellow },
    Typedef                     = { fg = s.yellow },

    Special                     = { fg = s.orange },
    SpecialChar                 = { fg = s.orange },
    Tag                         = { fg = s.green },
    Delimiter                   = { fg = b.fg_muted },
    SpecialComment              = { fg = b.fg_muted, italic = true },
    Debug                       = { fg = u.error },

    Underlined                  = { underline = true },
    Ignore                      = { fg = b.fg_muted },
    Error                       = { fg = u.error },
    Todo                        = { fg = s.yellow, bold = true },

    ["@variable"]               = { fg = b.fg_default },
    ["@variable.builtin"]       = { fg = s.red },
    ["@variable.parameter"]     = { fg = s.sky },
    ["@variable.member"]        = { fg = b.fg_default },

    ["@constant"]               = { fg = s.sky },
    ["@constant.builtin"]       = { fg = s.orange },
    ["@constant.macro"]         = { fg = s.cyan },

    ["@string"]                 = { fg = s.green },
    ["@string.escape"]          = { fg = s.orange },
    ["@string.special"]         = { fg = s.orange },
    ["@string.regexp"]          = { fg = s.orange },

    ["@character"]              = { fg = s.green },
    ["@number"]                 = { fg = s.orange },
    ["@float"]                  = { fg = s.orange },
    ["@boolean"]                = { fg = s.orange },

    ["@function"]               = { fg = s.blue },
    ["@function.builtin"]       = { fg = s.cyan },
    ["@function.call"]          = { fg = s.blue },
    ["@function.macro"]         = { fg = s.cyan },
    ["@function.method"]        = { fg = s.cyan },
    ["@function.method.call"]   = { fg = s.cyan },

    ["@constructor"]            = { fg = s.yellow },
    ["@operator"]               = { fg = b.fg_default },

    ["@keyword"]                = { fg = s.purple },
    ["@keyword.function"]       = { fg = s.purple },
    ["@keyword.operator"]       = { fg = s.purple },
    ["@keyword.return"]         = { fg = s.purple },
    ["@keyword.import"]         = { fg = s.cyan },
    ["@keyword.type"]           = { fg = s.yellow },
    ["@keyword.modifier"]       = { fg = s.purple },

    ["@type"]                   = { fg = s.yellow },
    ["@type.builtin"]           = { fg = s.yellow },
    ["@type.qualifier"]         = { fg = s.yellow },
    ["@type.definition"]        = { fg = s.yellow },

    ["@attribute"]              = { fg = s.sky },
    ["@property"]               = { fg = b.fg_default },
    ["@field"]                  = { fg = b.fg_default },

    ["@comment"]                = { fg = b.fg_muted, italic = true },
    ["@comment.todo"]           = { fg = s.yellow, bold = true },
    ["@comment.warning"]        = { fg = u.warning, bold = true },
    ["@comment.error"]          = { fg = u.error, bold = true },

    ["@tag"]                    = { fg = s.red },
    ["@tag.attribute"]          = { fg = s.sky },
    ["@tag.delimiter"]          = { fg = b.fg_muted },

    ["@markup.heading"]         = { fg = s.blue, bold = true },
    ["@markup.raw"]             = { fg = s.green },
    ["@markup.link"]            = { fg = u.info, underline = true },
    ["@markup.link.label"]      = { fg = s.blue },
    ["@markup.italic"]          = { italic = true },
    ["@markup.strong"]          = { bold = true },
    ["@markup.list"]            = { fg = s.orange },

    ["@diff.plus"]              = { fg = s.green },
    ["@diff.minus"]             = { fg = u.error },
    ["@diff.delta"]             = { fg = s.yellow },

    DiagnosticError             = { fg = u.error },
    DiagnosticWarn              = { fg = u.warning },
    DiagnosticInfo              = { fg = u.info },
    DiagnosticHint              = { fg = s.cyan },
    DiagnosticOk                = { fg = u.success },

    DiagnosticUnderlineError    = { undercurl = true, sp = u.error },
    DiagnosticUnderlineWarn     = { undercurl = true, sp = u.warning },
    DiagnosticUnderlineInfo     = { undercurl = true, sp = u.info },
    DiagnosticUnderlineHint     = { undercurl = true, sp = s.cyan },

    DiagnosticVirtualTextError  = { fg = u.error, bg = "#2B0C0E" },
    DiagnosticVirtualTextWarn   = { fg = u.warning, bg = "#2B2000" },
    DiagnosticVirtualTextInfo   = { fg = u.info, bg = "#051D4D" },
    DiagnosticVirtualTextHint   = { fg = s.cyan, bg = "#062025" },

    DiagnosticSignError         = { fg = u.error },
    DiagnosticSignWarn          = { fg = u.warning },
    DiagnosticSignInfo          = { fg = u.info },
    DiagnosticSignHint          = { fg = s.cyan },

    LspReferenceText            = { bg = b.bg_elevated },
    LspReferenceRead            = { bg = b.bg_elevated },
    LspReferenceWrite           = { bg = b.bg_elevated, underline = true },
    LspInlayHint                = { fg = b.fg_muted, bg = b.bg_surface, italic = true },
    LspSignatureActiveParameter = { fg = s.yellow, bold = true },

    TelescopeNormal             = { fg = b.fg_default, bg = b.bg_surface },
    TelescopeBorder             = { fg = b.border, bg = b.bg_surface },
    TelescopePromptBorder       = { fg = b.border, bg = b.bg_surface },
    TelescopeResultsBorder      = { fg = b.border, bg = b.bg_surface },
    TelescopePreviewBorder      = { fg = b.border, bg = b.bg_surface },
    TelescopeSelectionCaret     = { fg = s.orange },
    TelescopeSelection          = { bg = b.bg_elevated },
    TelescopeMatching           = { fg = s.yellow, bold = true },
    TelescopePromptPrefix       = { fg = s.orange },

    NvimTreeNormal              = { fg = b.fg_default, bg = b.bg_surface },
    NvimTreeFolderName          = { fg = s.blue },
    NvimTreeFolderIcon          = { fg = s.blue },
    NvimTreeOpenedFolderName    = { fg = s.blue, bold = true },
    NvimTreeRootFolder          = { fg = s.orange, bold = true },
    NvimTreeGitDirty            = { fg = s.yellow },
    NvimTreeGitNew              = { fg = s.green },
    NvimTreeGitDeleted          = { fg = u.error },
    NvimTreeSpecialFile         = { fg = s.cyan },
    NvimTreeIndentMarker        = { fg = b.border },
    NvimTreeWinSeparator        = { fg = b.border },

    GitSignsAdd                 = { fg = u.success },
    GitSignsChange              = { fg = u.warning },
    GitSignsDelete              = { fg = u.error },
    GitSignsAddNr               = { fg = u.success },
    GitSignsChangeNr            = { fg = u.warning },
    GitSignsDeleteNr            = { fg = u.error },

    IndentBlanklineChar         = { fg = b.bg_elevated },
    IndentBlanklineContextChar  = { fg = b.border },
    IblIndent                   = { fg = b.bg_elevated },
    IblScope                    = { fg = b.border },

    WhichKey                    = { fg = s.blue },
    WhichKeyGroup               = { fg = s.purple },
    WhichKeyDesc                = { fg = b.fg_default },
    WhichKeySeparator           = { fg = b.fg_muted },
    WhichKeyFloat               = { bg = b.bg_surface },

    CmpItemAbbr                 = { fg = b.fg_default },
    CmpItemAbbrDeprecated       = { fg = b.fg_muted, strikethrough = true },
    CmpItemAbbrMatch            = { fg = s.yellow, bold = true },
    CmpItemAbbrMatchFuzzy       = { fg = s.yellow },
    CmpItemKind                 = { fg = s.cyan },
    CmpItemMenu                 = { fg = b.fg_muted },

    BufferLineFill              = { bg = b.bg_deep },
    BufferLineBackground        = { fg = b.fg_muted, bg = b.bg_surface },
    BufferLineBufferSelected    = { fg = b.fg_default, bg = b.bg_deep, bold = true },
    BufferLineSeparator         = { fg = b.border, bg = b.bg_surface },
    BufferLineIndicatorSelected = { fg = s.blue },

    NotifyERRORBorder           = { fg = u.error },
    NotifyWARNBorder            = { fg = u.warning },
    NotifyINFOBorder            = { fg = u.info },
    NotifyDEBUGBorder           = { fg = b.fg_muted },
    NotifyERRORTitle            = { fg = u.error },
    NotifyWARNTitle             = { fg = u.warning },
    NotifyINFOTitle             = { fg = u.info },
    NotifyERRORIcon             = { fg = u.error },
    NotifyWARNIcon              = { fg = u.warning },
    NotifyINFOIcon              = { fg = u.info },
}

return M
