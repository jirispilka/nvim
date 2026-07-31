-- island.nvim — every hex sampled from the WebStorm Island Dark capture
local p = {
  bg = "#191a1c", cursorline = "#1f2024", chrome = "#26282c",
  tab_sel = "#233558", visual = "#233558",
  border = "#33353b", linenr = "#4b5059", accent = "#548af7",
  fg = "#bcbec4", muted = "#9da0a8", hint = "#7a7e85",
  inlay_bg = "#2a2c30", inlay_fg = "#868a91", lens = "#727782",
  kw = "#cf8e6d", str = "#6aab73", num = "#2aacb8", fn = "#56a8f5",
  const_ = "#c77dbb", decorator = "#b3ae60",
  comment = "#7a7e85", doc = "#5f826b",
  error = "#f75464", warn = "#d0a758", add = "#57a873", del = "#c2625c",
  diff_add = "#2a442d", diff_del = "#3a2426",
}

return {
  {
    "folke/tokyonight.nvim",
    opts = {
      style = "night",
      on_colors = function(c)
        c.bg, c.bg_dark, c.bg_float, c.bg_sidebar = p.bg, p.bg, p.bg, p.bg
        c.bg_statusline, c.bg_highlight, c.bg_visual = p.chrome, p.cursorline, p.visual
        c.border, c.border_highlight = p.border, p.accent
        c.fg, c.fg_dark, c.fg_sidebar, c.fg_gutter, c.comment = p.fg, p.muted, p.muted, p.linenr, p.comment
        c.blue, c.blue1, c.blue5, c.cyan = p.fn, p.accent, p.fn, p.num
        c.green, c.green1, c.teal = p.str, p.str, p.fg
        c.orange, c.yellow = p.kw, p.decorator
        c.magenta, c.purple, c.red = p.const_, p.const_, p.error
        c.error, c.warning, c.info, c.hint = p.error, p.warn, p.accent, p.hint
        c.git = { add = p.add, change = p.accent, delete = p.del }
        c.diff = { add = p.diff_add, change = "#1f2b3d", delete = p.diff_del, text = "#33502f" }
      end,
      on_highlights = function(hl)
        -- 1. keywords, and the primitives the IDE also paints as keywords
        for _, g in ipairs({
          "@keyword", "@keyword.function", "@keyword.import", "@keyword.return",
          "@keyword.operator", "@keyword.repeat", "@keyword.conditional",
          "@keyword.exception", "@keyword.coroutine", "@keyword.modifier",
          "@boolean", "@constant.builtin", "@type.builtin",
          "@lsp.type.keyword", "@lsp.type.modifier", "@lsp.type.builtinType",
        }) do hl[g] = { fg = p.kw } end

        -- 2. blue is ONLY method / function calls and language builtins
        for _, g in ipairs({
          "@function", "@function.call", "@function.method", "@function.method.call",
          "@function.builtin", "@lsp.type.function", "@lsp.type.method",
          "@lsp.typemod.function.declaration", "@lsp.typemod.method.declaration",
        }) do hl[g] = { fg = p.fn } end

        -- 3. everything structural stays default foreground: types, parameters,
        --    locals, operators, brackets. These MUST include the @lsp.type.*
        --    groups or the LSP repaints them teal/blue.
        for _, g in ipairs({
          "@type", "@type.definition", "@constructor", "@variable",
          "@variable.parameter",
          "@module", "@namespace", "@operator", "@punctuation",
          "@punctuation.bracket", "@punctuation.delimiter", "@punctuation.special",
          "@lsp.type.class", "@lsp.type.interface", "@lsp.type.enum",
          "@lsp.type.type", "@lsp.type.typeParameter", "@lsp.type.typeAlias",
          "@lsp.type.parameter", "@lsp.type.variable", "@lsp.type.namespace",
          "@lsp.typemod.class.declaration", "@lsp.typemod.interface.declaration",
          "@lsp.typemod.variable.declaration",
          "@lsp.typemod.parameter.declaration", "@lsp.typemod.variable.local",
          -- built-in classes (Object, Promise, Map) are default fg in the IDE;
          -- tokyonight links these to @type.builtin, which would paint them orange
          "@lsp.typemod.class.defaultLibrary", "@lsp.typemod.interface.defaultLibrary",
          "@lsp.typemod.type.defaultLibrary", "@lsp.typemod.namespace.defaultLibrary",
        }) do hl[g] = { fg = p.fg } end

        -- 3b. properties and fields are purple but NOT italic — declarations
        --     (serverMode, clientContext) and accesses (widget.name) alike
        for _, g in ipairs({
          "@property", "@field", "@variable.member",
          "@lsp.type.property", "@lsp.type.member",
          "@lsp.typemod.property.declaration", "@lsp.typemod.property.reference",
          "@lsp.typemod.property.readonly", "@lsp.typemod.property.static",
        }) do hl[g] = { fg = p.const_ } end

        -- 4. purple italic: statics, readonly consts, globals like JSON / log, self
        for _, g in ipairs({
          "@constant", "@variable.builtin", "@variable.parameter.builtin",
          "@lsp.typemod.variable.readonly", "@lsp.typemod.variable.static",
          "@lsp.typemod.enumMember.readonly", "@lsp.typemod.variable.defaultLibrary",
          -- SERVER_MODE-style const/enum types that the IDE italicises
          "@lsp.typemod.type.readonly", "@lsp.typemod.typeAlias.readonly",
          "@lsp.type.enumMember", "@lsp.typemod.enumMember.declaration",
        }) do hl[g] = { fg = p.const_, italic = true } end
        hl["@constant.macro"] = { fg = p.const_, italic = true }
        hl["@property.json"]  = { fg = p.const_ }
        hl["@label.json"]     = { fg = p.const_ }
        hl["@property.yaml"]  = { fg = p.const_ }

        -- 5. literals, decorators, comments
        hl["@string"]                = { fg = p.str }
        hl["@string.documentation"]   = { fg = p.str, italic = true }
        hl["@string.escape"]          = { fg = p.kw }
        hl["@string.special"]         = { fg = p.str }
        hl["@number"]                 = { fg = p.num }
        hl["@number.float"]           = { fg = p.num }
        hl["@lsp.type.number"]        = { fg = p.num }
        hl["@attribute"]              = { fg = p.decorator }
        hl["@attribute.python"]       = { fg = p.decorator }
        hl["@lsp.type.decorator"]     = { fg = p.decorator }
        hl["@lsp.mod.decorator"]      = { fg = p.decorator }
        hl.Comment                    = { fg = p.comment }
        hl["@comment"]                = { fg = p.comment }
        hl["@comment.documentation"]  = { fg = p.doc, italic = true }
        hl["@lsp.type.comment"]       = {}

        -- 6. editor chrome
        hl.Normal        = { bg = p.bg, fg = p.fg }
        hl.NormalFloat   = { bg = p.bg, fg = p.fg }
        hl.FloatBorder   = { bg = p.bg, fg = p.border }
        hl.CursorLine    = { bg = p.cursorline }
        hl.CursorLineNr  = { fg = p.linenr }
        hl.LineNr        = { fg = p.linenr }
        hl.Visual        = { bg = p.visual }
        hl.Search        = { bg = "#32593d", fg = p.fg }
        hl.IncSearch     = { bg = "#1d4681", fg = p.fg }
        hl.WinSeparator  = { fg = p.chrome }
        -- the caret: a light block like the IDE, not the terminal's green
        hl.Cursor        = { bg = p.fg, fg = p.bg }
        hl.lCursor       = { bg = p.fg, fg = p.bg }
        hl.TermCursor    = { bg = p.fg, fg = p.bg }
        hl.CursorLineSign = { bg = p.cursorline }
        hl.StatusLine    = { bg = p.chrome, fg = p.muted }
        hl.LspInlayHint  = { bg = p.inlay_bg, fg = p.inlay_fg }
        hl.LspCodeLens   = { fg = p.lens }
        hl.LspCodeLensSeparator = { fg = p.lens }

        -- 7. tabs: the active tab is a solid blue fill, not an underline
        hl.TabLine       = { bg = p.bg, fg = p.muted }
        hl.TabLineFill   = { bg = p.bg }
        hl.TabLineSel    = { bg = p.tab_sel, fg = "#d1d3d9" }
        hl.BufferLineFill = { bg = p.bg }
        hl.BufferLineBackground = { bg = p.bg, fg = p.muted }
        hl.BufferLineBufferSelected = { bg = p.tab_sel, fg = "#d1d3d9", bold = false }
        hl.BufferLineIndicatorSelected = { bg = p.tab_sel, fg = p.accent }
        hl.BufferLineCloseButtonSelected = { bg = p.tab_sel, fg = p.hint }
        hl.BufferLineSeparatorSelected = { bg = p.tab_sel, fg = p.tab_sel }

        -- 8. snacks.explorer (LazyVim's file tree) and mini.icons hues
        hl.Directory                  = { fg = "#dfe1e5" }
        hl.SnacksPicker               = { bg = p.bg, fg = p.fg }
        hl.SnacksPickerBorder         = { bg = p.bg, fg = p.chrome }
        hl.SnacksPickerTitle          = { bg = p.bg, fg = p.hint }
        hl.SnacksPickerFooter         = { bg = p.bg, fg = p.hint }
        hl.SnacksPickerPrompt         = { bg = p.bg, fg = p.hint }
        hl.SnacksPickerInput          = { bg = p.bg, fg = p.fg }
        hl.SnacksPickerInputBorder    = { bg = p.bg, fg = p.chrome }
        hl.SnacksPickerInputTitle     = { bg = p.bg, fg = p.hint }
        hl.SnacksPickerInputSearch    = { fg = p.kw }
        hl.SnacksPickerList           = { bg = p.bg, fg = p.muted }
        hl.SnacksPickerListBorder     = { bg = p.bg, fg = p.chrome }
        hl.SnacksPickerListTitle      = { bg = p.bg, fg = p.hint }
        hl.SnacksPickerListCursorLine = { bg = p.tab_sel, fg = "#dfe1e5" }
        hl.SnacksPickerDir            = { fg = p.hint }
        hl.SnacksPickerFile           = { fg = p.muted }
        hl.SnacksPickerDirectory      = { fg = "#dfe1e5" }
        hl.SnacksPickerTree           = { fg = "#2a2c30" }
        hl.SnacksPickerIndent         = { fg = "#2a2c30" }
        hl.SnacksPickerPathHidden     = { fg = "#6f737a" }
        hl.SnacksPickerPathIgnored    = { fg = "#6f737a" }
        hl.SnacksPickerMatch          = { fg = p.kw, bold = true }
        hl.SnacksPickerSelected       = { fg = p.accent }
        hl.SnacksPickerGitStatusAdded     = { fg = p.add }
        hl.SnacksPickerGitStatusModified  = { fg = p.accent }
        hl.SnacksPickerGitStatusDeleted   = { fg = p.del }
        hl.SnacksPickerGitStatusUntracked = { fg = "#868a91" }
        hl.SnacksPickerGitStatusIgnored   = { fg = "#6f737a" }
        hl.SnacksIndent               = { fg = p.chrome }
        hl.SnacksIndentScope          = { fg = "#3b3f46" }
        -- mini.icons paints per-category hues; flatten them to one badge tone
        -- (kept for reference — uncomment to go back to the monochrome tree)
        -- for _, g in ipairs({
        --   "MiniIconsAzure", "MiniIconsBlue", "MiniIconsCyan", "MiniIconsGreen",
        --   "MiniIconsOrange", "MiniIconsPurple", "MiniIconsRed", "MiniIconsYellow",
        -- }) do hl[g] = { fg = "#6f8fc4" } end
        -- ponytail: explicit hues, not mini.icons defaults — those link to
        -- Diagnostic*/Constant, which our on_colors makes gray and brown
        hl.MiniIconsAzure  = { fg = p.fn }
        hl.MiniIconsBlue   = { fg = p.accent }
        hl.MiniIconsCyan   = { fg = p.num }
        hl.MiniIconsGreen  = { fg = p.str }
        hl.MiniIconsOrange = { fg = p.kw }
        hl.MiniIconsPurple = { fg = p.const_ }
        hl.MiniIconsRed    = { fg = p.del }
        hl.MiniIconsYellow = { fg = p.decorator }
        hl.MiniIconsGrey   = { fg = "#868a91" }

        -- 9. gitsigns + diagnostics
        hl.GitSignsAdd    = { fg = p.add }
        hl.GitSignsChange = { fg = p.accent }
        hl.GitSignsDelete = { fg = p.del }
        hl.DiffAdd        = { bg = p.diff_add }
        hl.DiffChange     = { bg = "#1f2b3d" }
        hl.DiffText       = { bg = "#33502f" }
        -- ponytail: DiffDelete only ever paints *filler* lines — the gap where the
        -- other pane has lines this one doesn't. Nothing was deleted here, so a
        -- loud pink block is a lie. fg = bg hides the `fillchars` diff glyphs.
        hl.DiffDelete     = { bg = p.cursorline, fg = p.cursorline }
        hl.DiagnosticError = { fg = p.error }
        hl.DiagnosticWarn  = { fg = p.warn }
        hl.DiagnosticHint  = { fg = p.hint }
        hl.DiagnosticUnderlineError = { undercurl = true, sp = p.error }
        hl.DiagnosticUnderlineWarn  = { undercurl = true, sp = p.warn }
        hl.DiagnosticUnderlineHint  = { underdotted = true, sp = p.hint }
      end,
    },
  },
  { "LazyVim/LazyVim", opts = { colorscheme = "tokyonight" } },
}
