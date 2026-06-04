-- MUFFIN
-- created on https://nvimcolors.com

-- Clear existing highlights and reset syntax
vim.cmd('highlight clear')
vim.cmd('syntax reset')

-- Basic UI elements
vim.cmd('highlight Normal guibg=#fdf233 guifg=#000000')
vim.cmd('highlight NonText guibg=#3d52b3 guifg=#3d52b3')
vim.cmd('highlight CursorLine guibg=#5b6bf3')
vim.cmd('highlight LineNr guifg=#b4b9f5')
vim.cmd('highlight CursorLineNr guifg=#f5f5f5')
vim.cmd('highlight SignColumn guibg=#3d52b3')
vim.cmd('highlight StatusLine gui=bold guibg=#2d3a91 guifg=#f5f5f5')
vim.cmd('highlight StatusLineNC gui=bold guibg=#2d3a91 guifg=#9198c3')
vim.cmd('highlight Directory guifg=#e47ef7')
vim.cmd('highlight Visual guibg=#7d87f7')
vim.cmd('highlight Search guibg=#b4b9f5 guifg=#3d52b3')
vim.cmd('highlight CurSearch guibg=#e47ef7 guifg=#3d52b3')
vim.cmd('highlight IncSearch gui=None guibg=#e47ef7 guifg=#3d52b3')
vim.cmd('highlight MatchParen guibg=#b4b9f5 guifg=#3d52b3')
vim.cmd('highlight Pmenu guibg=#4f60f1 guifg=#f5f5f5')
vim.cmd('highlight PmenuSel guibg=#e47ef7 guifg=#f5f5f5')
vim.cmd('highlight PmenuSbar guibg=#7a84d6 guifg=#f5f5f5')
vim.cmd('highlight VertSplit guifg=#2d3a91')
vim.cmd('highlight MoreMsg guifg=#d8d9f5')
vim.cmd('highlight Question guifg=#d8d9f5')
vim.cmd('highlight Title guifg=#e47ef7')

-- Syntax highlighting
vim.cmd('highlight Comment guifg=#a1a7f5 gui=italic')
vim.cmd('highlight Constant guifg=#f5f5f5')
vim.cmd('highlight Identifier guifg=#e47ef7')
vim.cmd('highlight Statement guifg=#7cd5ff')
vim.cmd('highlight PreProc guifg=#7cd5ff')
vim.cmd('highlight Type guifg=#ffea61 gui=None')
vim.cmd('highlight Special guifg=#d8d9f5')

-- Refined syntax highlighting
vim.cmd('highlight String guifg=#f5f5f5')
vim.cmd('highlight Number guifg=#ffb080')
vim.cmd('highlight Boolean guifg=#f5f5f5')
vim.cmd('highlight Function guifg=#e47ef7')
vim.cmd('highlight Keyword guifg=#7cd5ff gui=italic')

-- Html syntax highlighting
vim.cmd('highlight Tag guifg=#e47ef7')
vim.cmd('highlight @tag.delimiter guifg=#d8d9f5')
vim.cmd('highlight @tag.attribute guifg=#e47ef7')

-- Messages
vim.cmd('highlight ErrorMsg guifg=#ff6666')
vim.cmd('highlight Error guifg=#ff6666')
vim.cmd('highlight DiagnosticError guifg=#ff6666')
vim.cmd('highlight DiagnosticVirtualTextError guibg=#5054ab guifg=#ff6666')
vim.cmd('highlight WarningMsg guifg=#ffd700')
vim.cmd('highlight DiagnosticWarn guifg=#ffd700')
vim.cmd('highlight DiagnosticVirtualTextWarn guibg=#505fa1 guifg=#ffd700')
vim.cmd('highlight DiagnosticInfo guifg=#00b3ff')
vim.cmd('highlight DiagnosticVirtualTextInfo guibg=#375cbb guifg=#00b3ff')
vim.cmd('highlight DiagnosticHint guifg=#00ffff')
vim.cmd('highlight DiagnosticVirtualTextHint guibg=#3763bb guifg=#00ffff')
vim.cmd('highlight DiagnosticOk guifg=#72ff72')

-- Common plugins
vim.cmd('highlight CopilotSuggestion guifg=#a1a7f5') -- Copilot suggestion
vim.cmd('highlight TelescopeSelection guibg=#7d87f7') -- Telescope selection
