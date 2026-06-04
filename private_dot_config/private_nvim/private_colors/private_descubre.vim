hi Normal guifg=#abb2bf guibg=#282c34 ctermfg=145 ctermbg=235
hi Cursor guifg=#282c34 guibg=#61afef ctermfg=235 ctermbg=39
hi CursorLine guifg=NONE guibg=#2c323c ctermfg=NONE ctermbg=236 gui=NONE cterm=NONE
hi CursorLineNr guifg=fg ctermfg=fg gui=NONE cterm=NONE
hi Visual guifg=NONE guibg=#3e4452 ctermfg=NONE ctermbg=237
hi LineNr guifg=#4b5263 ctermfg=238
hi NonText guifg=#3b4048 ctermfg=238
hi SpecialKey guifg=#3b4048 ctermfg=238
hi StatusLine guifg=NONE guibg=#3e4451 ctermfg=NONE ctermbg=238 gui=NONE cterm=NONE
hi StatusLineNC guifg=#5c6370 ctermfg=59 gui=NONE cterm=NONE
hi VertSplit guifg=#3e4452 ctermfg=59 gui=NONE cterm=NONE
hi TabLine guifg=#5c6370 guibg=NONE ctermfg=59 ctermbg=NONE gui=NONE cterm=NONE
hi TabLineFill guifg=NONE ctermfg=NONE gui=NONE cterm=NONE
hi TabLineSel guifg=#abb2bf ctermfg=145 gui=NONE cterm=NONE
hi ColorColumn guibg=#2c323c ctermbg=236 gui=NONE cterm=NONE
hi SignColumn NONE
hi FoldColumn NONE
hi Folded guifg=#5c6370 ctermfg=59
hi Pmenu guifg=#abb2bf guibg=#3e4452 ctermfg=145 ctermbg=237
hi PmenuSbar guibg=#2c323c ctermbg=236
hi PmenuSel guifg=#2c323c guibg=#61afef ctermfg=236 ctermbg=39 gui=NONE cterm=NONE
hi PmenuThumb guibg=#abb2bf ctermbg=145
hi WildMenu guifg=#282c34 guibg=#61afef ctermfg=235 ctermbg=39
hi DiffAdd guifg=#282c34 guibg=#98c379 ctermfg=235 ctermbg=114
hi DiffChange guifg=#e5c07b ctermfg=180 gui=underline cterm=underline
hi DiffDelete guifg=#282c34 guibg=#e06c75 ctermfg=235 ctermbg=204
hi DiffText guifg=#282c34 guibg=#e5c07b ctermfg=235 ctermbg=180
hi MatchParen guifg=#61afef guibg=NONE ctermfg=39 ctermbg=NONE gui=underline cterm=underline
hi Search guifg=#282c34 guibg=#e5c07b ctermfg=235 ctermbg=180
hi IncSearch guifg=#e5c07b guibg=#5c6370 ctermfg=180 ctermbg=59
hi DiagnosticError guifg=#e06c75 ctermfg=204
hi DiagnosticHint guifg=#56b6c2 ctermfg=38
hi DiagnosticInfo guifg=#61afef ctermfg=39
hi DiagnosticWarn guifg=#e5c07b ctermfg=180
hi ErrorMsg guifg=#e06c75 guibg=NONE ctermfg=204 ctermbg=NONE gui=NONE cterm=NONE
hi WarningMsg guifg=#e5c07b ctermfg=180
hi Question guifg=#c678dd ctermfg=170
hi MoreMsg guifg=#98c379 ctermfg=114
hi Directory guifg=#61afef ctermfg=39
hi SpellBad guifg=#e06c75 ctermfg=204 gui=underline cterm=underline
hi SpellCap guifg=#d19a66 ctermfg=173
hi SpellLocal guifg=#d19a66 ctermfg=173
hi SpellRare guifg=#d19a66 ctermfg=173
hi Title guifg=#98c379 ctermfg=114 gui=NONE cterm=NONE
hi Conceal
hi Boolean guifg=#d19a66 ctermfg=173
hi Character guifg=#98c379 ctermfg=114
hi Comment guifg=#5c6370 ctermfg=59
hi Conditional guifg=#c678dd ctermfg=170
hi Constant guifg=#56b6c2 ctermfg=38
hi Debug guifg=NONE ctermfg=NONE
hi Define guifg=#c678dd ctermfg=170
hi Delimiter guifg=NONE ctermfg=NONE
hi Error guifg=#e06c75 guibg=NONE ctermfg=204 ctermbg=NONE gui=NONE cterm=NONE
hi Exception guifg=#c678dd ctermfg=170
hi Define guifg=#c678dd ctermfg=170
hi Float guifg=#d19a66 ctermfg=173
hi Function guifg=#61afef ctermfg=39
hi Number guifg=#d19a66 ctermfg=173
hi Operator guifg=#c678dd ctermfg=170
hi Identifier guifg=#e06c75 ctermfg=204 gui=NONE cterm=NONE
hi Include guifg=#61afef ctermfg=39
hi Keyword guifg=#c678dd ctermfg=170
hi Label guifg=#c678dd ctermfg=170
hi Macro guifg=#c678dd ctermfg=170
hi PreCondit guifg=#e5c07b ctermfg=180
hi PreProc guifg=#e5c07b ctermfg=180
hi Repeat guifg=#c678dd ctermfg=170
hi Special guifg=#61afef ctermfg=39
hi SpecialChar guifg=#d19a66 ctermfg=173
hi SpecialComment guifg=#5c6370 ctermfg=59
hi Statement guifg=#c678dd ctermfg=170 gui=NONE cterm=NONE
hi StorageClass guifg=#e5c07b ctermfg=180
hi String guifg=#98c379 ctermfg=114
hi Structure guifg=#e5c07b ctermfg=180
hi Tag guifg=NONE ctermfg=NONE
hi Todo guifg=#c678dd guibg=NONE ctermfg=170 ctermbg=NONE gui=NONE cterm=NONE
hi Type guifg=#e5c07b ctermfg=180 gui=NONE cterm=NONE
hi Typedef guifg=#e5c07b ctermfg=180

" ===
" == Built-in groups
" ===

" Syntax: Netrw
hi! link netrwDir Function
hi! link netrwHelpCmd Special
hi netrwMarkFile gui=reverse cterm=reverse

" Syntax: vim
hi vimVar guifg=fg ctermfg=fg

" Syntax: lua
hi! link luaFunction Function
hi! link luaConstant Boolean
hi luaTable guifg=fg ctermfg=fg

" Syntax: html
hi! link htmlEndTag Function

" Syntax: javascript
hi javaScript guifg=fg ctermfg=fg
hi javaScriptBraces guifg=fg ctermfg=fg

" Syntax: typescript
hi typescriptBraces guifg=fg ctermfg=fg
hi typescriptParens guifg=fg ctermfg=fg
hi! link typescriptImport Keyword
hi! link typescriptTry Keyword
hi! link typescriptExceptions Keyword

" Treesitter
if has('nvim-0.8')
  hi @variable guifg=fg ctermfg=fg
  hi @constructor.lua guifg=fg ctermfg=fg
else
  hi TSVariable guifg=fg ctermfg=fg
  hi luaTSConstructor guifg=fg ctermfg=fg
endif

" ===
" == Terminal colors
" ===

if has('nvim')
  let g:terminal_color_0 = '#282c34'
  let g:terminal_color_1 = '#e06c75'
  let g:terminal_color_2 = '#98c379'
  let g:terminal_color_3 = '#e5c07b'
  let g:terminal_color_4 = '#61afef'
  let g:terminal_color_5 = '#c678dd'
  let g:terminal_color_6 = '#56b6c2'
  let g:terminal_color_7 = '#abb2bf'
  let g:terminal_color_8 = '#3e4452'
  let g:terminal_color_9 = '#be5046'
  let g:terminal_color_10 = '#98c379'
  let g:terminal_color_11 = '#d19a66'
  let g:terminal_color_12 = '#61afef'
  let g:terminal_color_13 = '#c678dd'
  let g:terminal_color_14 = '#56b6c2'
  let g:terminal_color_15 = '#5c6370'
else
  let g:terminal_ansi_colors = [
  \  '#282c34', '#e06c75', '#98c379', '#e5c07b',
  \  '#61afef', '#c678dd', '#56b6c2', '#abb2bf',
  \  '#3e4452', '#be5046', '#98c379', '#d19a66',
  \  '#61afef', '#c678dd', '#56b6c2', '#5c6370'
  \]
endif