--
-- Built with,
--
--        ,gggg,
--       d8" "8I                         ,dPYb,
--       88  ,dP                         IP'`Yb
--    8888888P"                          I8  8I
--       88                              I8  8'
--       88        gg      gg    ,g,     I8 dPgg,
--  ,aa,_88        I8      8I   ,8'8,    I8dP" "8I
-- dP" "88P        I8,    ,8I  ,8'  Yb   I8P    I8
-- Yb,_,d88b,,_   ,d8b,  ,d8b,,8'_   8) ,d8     I8,
--  "Y8P"  "Y888888P'"Y88P"`Y8P' "YY8P8P88P     `Y8
--

-- This is a starter colorscheme for use with Lush,
-- for usage guides, see :h lush or :LushRunTutorial

--
-- Note: Because this is a lua file, vim will append it to the runtime,
--       which means you can require(...) it in other lua code (this is useful),
--       but you should also take care not to conflict with other libraries.
--
--       (This is a lua quirk, as it has somewhat poor support for namespacing.)
--
--       Basically, name your file,
--
--       "super_theme/lua/lush_theme/super_theme_dark.lua",
--
--       not,
--
--       "super_theme/lua/dark.lua".
--
--       With that caveat out of the way...
--

-- Enable lush.ify on this file, run:
--
--  `:Lushify`
--
--  or
--
--  `:lua require('lush').ify()`

local lush = require('lush')
local hsl = lush.hsl

-- LSP/Linters mistakenly show `undefined global` errors in the spec, they may
-- support an annotation like the following. Consult your server documentation.
---@diagnostic disable: undefined-global
local theme = lush(function(injected_functions)
  local sym = injected_functions.sym
  return {
     ColorColumn    {  fg = hsl("#f48123"), bg = hsl("#070636") },
     Conceal        {  fg = hsl("#bdc366"), bg = hsl("#080636") },
     Cursor         {  fg = hsl("#a7ae6e"), bg = hsl("#444444") },
     CurSearch      {  fg = hsl("#446380"), bg = hsl("#090635") },
     lCursor        {  fg = hsl("#65609f"), bg = hsl("#090635") },
     CursorIM       {  fg = hsl("#5c5ec8"), bg = hsl("#0a0635") },
     CursorColumn   {  fg = hsl("#686362"), bg = hsl("#222222") },
     CursorLine     {  fg = hsl("#fa630b"), bg = hsl("#222222") },
     Directory      {  fg = hsl("#81605d"), bg = hsl("#0c0734") },
     DiffAdd        {  fg = hsl("#6260ad"), bg = hsl("#0c0734") },
     DiffChange     {  fg = hsl("#ed9632"), bg = hsl("#0d0734") },
     DiffDelete     {  fg = hsl("#955d5a"), bg = hsl("#0d0733") },
     DiffText       {  fg = hsl("#b3ba6a"), bg = hsl("#0e0733") },
     EndOfBuffer    {  fg = hsl("#475ef0"), bg = hsl("#0e0733") },
     TermCursor     {  fg = hsl("#a0a870"), bg = hsl("#0f0733") },
     TermCursorNC   {  fg = hsl("#909974"), bg = hsl("#0f0733") },
     ErrorMsg       {  fg = hsl("#8e9775"), bg = hsl("#100732") },
     VertSplit      {  fg = hsl("#9d5b58"), bg = hsl("#100732") },
     Folded         {  fg = hsl("#b95452"), bg = hsl("#100732") },
     FoldColumn     {  fg = hsl("#f18a2a"), bg = hsl("#110732") },
     SignColumn     {  fg = hsl("#636364"), bg = hsl("#110731") },
     IncSearch      {  fg = hsl("#486480"), bg = hsl("#120731") },
     Substitute     {  fg = hsl("#eaa038"), bg = hsl("#120731") },
     LineNr         {  fg = hsl("#a5ac6f"), bg = hsl("#120731") },
     LineNrAbove    {  fg = hsl("#dbbd4f"), bg = hsl("#130830") },
     LineNrBelow    {  fg = hsl("#6460a6"), bg = hsl("#130830") },
     CursorLineNr   {  fg = hsl("#d8c252"), bg = hsl("#222222") },
     CursorLineFold {  fg = hsl("#afb66b"), bg = hsl("#222222") },
     CursorLineSign {  fg = hsl("#b9bf68"), bg = hsl("#222222") },
     MatchParen     {  fg = hsl("#9a5c59"), bg = hsl("#000000") },
     ModeMsg        {  fg = hsl("#b6bb69"), bg = hsl("#000000") },
     MsgArea        {  fg = hsl("#ea9d37"), bg = hsl("#000000") },
     MsgSeparator   {  fg = hsl("#666362"), bg = hsl("#000000") },
     MoreMsg        {  fg = hsl("#625fb2"), bg = hsl("#000000") },
     NonText        {  fg = hsl("#a75a56"), bg = hsl("#000000") },
     Normal         {  fg = hsl("#586e7e"), bg = hsl("#000000"), gui = "dim" },
     NormalFloat    {  fg = hsl("#505ce3"), bg = hsl("#000000") },
     FloatBorder    {  fg = hsl("#666280"), bg = hsl("#000000") },
     FloatTitle     {  fg = hsl("#60747d"), bg = hsl("#000000") },
     NormalNC       {  fg = hsl("#6a6362"), bg = hsl("#000000") },
     Pmenu          {  fg = hsl("#d24a4c"), bg = hsl("#000000") },
     PmenuSel       {  fg = hsl("#a05b57"), bg = hsl("#18092d") },
     PmenuKind      {  fg = hsl("#8c5f5b"), bg = hsl("#19092c") },
     PmenuKindSel   {  fg = hsl("#adb46c"), bg = hsl("#19092c") },
     PmenuExtra     {  fg = hsl("#565fd7"), bg = hsl("#19092c") },
     PmenuExtraSel  {  fg = hsl("#838e77") },
     PmenuSbar      {  fg = hsl("#65609c") },
     PmenuThumb     {  fg = hsl("#fa650e") },
     Question       {  fg = hsl("#64636d") },
     QuickFixLine   {  fg = hsl("#8a5f5c") },
     Search         {  fg = hsl("#d4c858") },
     SpecialKey     {  fg = hsl("#e7a63e") },
     SpellBad       {  fg = hsl("#666193") },
     SpellCap       {  fg = hsl("#656272") },
     SpellLocal     {  fg = hsl("#6c6261") },
     SpellRare      {  fg = hsl("#656277") },
     StatusLine     {  fg = hsl("#c15250") },
     StatusLineNC   {  fg = hsl("#fb5c07") },
     TabLine        {  fg = hsl("#949d73") },
     TabLineFill    {  fg = hsl("#e3ae43") },
     TabLineSel     {  fg = hsl("#a25b57") },
     Title          {  fg = hsl("#5b5fcd") },
     Visual         {  fg = hsl("#cdd15f") },
     VisualNOS      {  fg = hsl("#d3c959") },
     WarningMsg     {  fg = hsl("#fa650f") },
     Whitespace     {  fg = hsl("#666198") },
     Winseparator   {  fg = hsl("#416080") },
     WildMenu       {  fg = hsl("#625fb4") },
     WinBar         {  fg = hsl("#985d59") },
     WinBarNC       {  fg = hsl("#3e5f80") },
     Comment        {  fg = hsl("#c8cd62") },
     Constant       {  fg = hsl("#818c77") },
     String         {  fg = hsl("#71807a") },
     Character      {  fg = hsl("#c6cb63") },
     Number         {  fg = hsl("#646363") },
     Boolean        {  fg = hsl("#6a7b7b") },
     Float          {  fg = hsl("#d0cc5b") },
     Identifier     {  fg = hsl("#f28a28") },
     Function       {  fg = hsl("#b25653") },
     Statement      {  fg = hsl("#535cde") },
     Conditional    {  fg = hsl("#3a5efc") },
     Repeat         {  fg = hsl("#3d5dfa") },
     Label          {  fg = hsl("#d9c051") },
     Operator       {  fg = hsl("#5e727d") },
     Keyword        {  fg = hsl("#f6761b") },
     Exception      {  fg = hsl("#aa5955") },
     PreProc        {  fg = hsl("#ac5855") },
     Include        {  fg = hsl("#666285") },
     Define         {  fg = hsl("#5f5fc1") },
     Macro          {  fg = hsl("#8f5e5b") },
     PreCondit      {  fg = hsl("#9f5a57") },
     Type           {  fg = hsl("#375cff") },
     StorageClass   {  fg = hsl("#dcbb4d") },
     Structure      {  fg = hsl("#65777c") },
     Typedef        {  fg = hsl("#f08e2b") },
     Special        {  fg = hsl("#4d687f") },
     SpecialChar    {  fg = hsl("#f57b1e") },
     Tag            {  fg = hsl("#4b667f"), gui = "bin" },
     Delimiter      {  fg = hsl("#7a615f") },
     SpecialComment {  fg = hsl("#7a8779") },
     Debug          {  fg = hsl("#c25250") },
     Underlined     { gui = "underline",  fg = hsl("#f86c15") },
     Ignore         {  fg = hsl("#879276") },
     Error          {  fg = hsl("#e6a63f") },
     Todo           {  fg = hsl("#67797c") },
     LspReferenceText            {   fg = hsl("#fc5705") },
     LspReferenceRead            {   fg = hsl("#566d7e") },
     LspReferenceWrite           {   fg = hsl("#605fb7") },
     LspCodeLens                 {   fg = hsl("#98a172") },
     LspCodeLensSeparator        {   fg = hsl("#cfcd5d") },
     LspSignatureActiveParameter {   fg = hsl("#666191") },
     DiagnosticError            {   fg = hsl("#5a5ecf") },
     DiagnosticWarn             {   fg = hsl("#d7c354") },
     DiagnosticInfo             {   fg = hsl("#ef922f") },
     DiagnosticHint             {   fg = hsl("#bfc566") },
     DiagnosticOk               {   fg = hsl("#66627b") },
     DiagnosticVirtualTextError {   fg = hsl("#fb5e09") },
     DiagnosticVirtualTextWarn  {   fg = hsl("#7c8978") },
     DiagnosticVirtualTextInfo  {   fg = hsl("#eb9a36") },
     DiagnosticVirtualTextHint  {   fg = hsl("#a95955") },
     DiagnosticVirtualTextOk    {   fg = hsl("#f38525") },
     DiagnosticUnderlineError   {   fg = hsl("#b2b86b") },
     DiagnosticUnderlineWarn    {   fg = hsl("#615fb9") },
     DiagnosticUnderlineInfo    {   fg = hsl("#bf5250") },
     DiagnosticUnderlineHint    {   fg = hsl("#c0c765") },
     DiagnosticUnderlineOk      {   fg = hsl("#ee9230") },
     DiagnosticFloatingError    {   fg = hsl("#4c5ee8") },
     DiagnosticFloatingWarn     {   fg = hsl("#965d59") },
     DiagnosticFloatingInfo     {   fg = hsl("#65619a") },
     DiagnosticFloatingHint     {   fg = hsl("#e9a03a") },
     DiagnosticFloatingOk       {   fg = hsl("#b7bd69") },
     DiagnosticSignError        {   fg = hsl("#666189") },
     DiagnosticSignWarn         {   fg = hsl("#7e615e") },
     DiagnosticSignInfo         {   fg = hsl("#5b707d") },
     DiagnosticSignHint         {   fg = hsl("#b15754") },
     DiagnosticSignOk           {   fg = hsl("#ed9633") },
        sym"@text.literal"      {  fg = hsl("#f77118") },
     sym"@text.reference"    {  fg = hsl("#ad5854") },
     sym"@text.title"        {  fg = hsl("#9aa371") },
     sym"@text.uri"          {  fg = hsl("#cbd160") },
     sym"@text.underline"    {  fg = hsl("#6e6261") },
     sym"@text.todo"         {  fg = hsl("#ec9934") },
     sym"@comment"           {  fg = hsl("#f57c20") },
     sym"@punctuation"       {  fg = hsl("#6460ab") },
     sym"@constant"          {  fg = hsl("#9b5c58") },
     sym"@constant.builtin"  {  fg = hsl("#73827a") },
     sym"@constant.macro"    {  fg = hsl("#646366") },
     sym"@define"            {  fg = hsl("#66618c") },
     sym"@macro"             {  fg = hsl("#a55a56") },
     sym"@string"            {  fg = hsl("#899476") },
     sym"@string.escape"     {  fg = hsl("#425df5") },
     sym"@string.special"    {  fg = hsl("#e0b248") },
     sym"@character"         {  fg = hsl("#a9b06d") },
     sym"@character.special" {  fg = hsl("#e5a940") },
     sym"@number"            {  fg = hsl("#c2c964") },
     sym"@boolean"           {  fg = hsl("#595dd2") },
     sym"@float"             {  fg = hsl("#63757c") },
     sym"@function"          {  fg = hsl("#bbc167") },
     sym"@function.builtin"  {  fg = hsl("#ca4e4e") },
     sym"@function.macro"    {  fg = hsl("#6e7e7b") },
     sym"@parameter"         {  fg = hsl("#64636b") },
     sym"@method"            {  fg = hsl("#6560a1") },
     sym"@field"             {  fg = hsl("#f96b13") },
     sym"@property"          {  fg = hsl("#6c7c7b") },
     sym"@constructor"       {  fg = hsl("#405cf7") },
     sym"@conditional"       {  fg = hsl("#ddb94c") },
     sym"@repeat"            {  fg = hsl("#c74f4f") },
     sym"@label"             {  fg = hsl("#915e5a") },
     sym"@operator"          {  fg = hsl("#fc5603") },
     sym"@keyword"           {  fg = hsl("#575dd4") },
     sym"@exception"         {  fg = hsl("#666187") },
     sym"@variable"          {  fg = hsl("#66627e") },
     sym"@type"              {  fg = hsl("#935e5a") },
     sym"@type.definition"   {  fg = hsl("#be5351") },
     sym"@storageclass"      {  fg = hsl("#445ef2") },
     sym"@structure"         {  fg = hsl("#f87016") },
     sym"@namespace"         {  fg = hsl("#b45653") },
     sym"@include"           {  fg = hsl("#7f615e") },
     sym"@preproc"           {  fg = hsl("#e4ab42") },
     sym"@debug"             {  fg = hsl("#929b74") },
     sym"@tag"               {  fg = hsl("#e8a33b") },
}
end)

-- Return our parsed theme for extension or use elsewhere.
return theme

-- vi:nowrap
