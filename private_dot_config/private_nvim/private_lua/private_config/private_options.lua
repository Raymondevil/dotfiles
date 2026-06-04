vim.g.mapleader = ","
vim.cmd("filetype plugin indent on") --indent on

vim.cmd [[colorscheme canala]]
vim.opt.autowrite = true
vim.opt.backspace = "indent,eol,start"
vim.opt.backup = false
vim.opt.breakindent = false
vim.opt.clipboard = "unnamedplus"
vim.opt.cmdheight = 1
vim.opt.completeopt = "menu,menuone,noselect"
vim.opt.conceallevel = 0
vim.opt.confirm = true
vim.opt.fileencoding = "utf-8"
vim.opt.formatoptions = "jlnqt"
vim.opt.grepformat = "%f:%l:%c:%m"
vim.opt.hlsearch = true
vim.opt.ignorecase = true
vim.opt.inccommand = "split"
vim.opt.laststatus = 3
vim.opt.list = true
--vim.opt.listchars = {trail = "", nbsp = "_", extends = ">", precedes = "<"}
vim.opt.listchars = {trail = "", tab = " ", nbsp = "_", extends = ">", precedes = "<"}
vim.opt.mouse = "a"
vim.opt.number = false
vim.opt.pumblend = 10
vim.opt.pumheight = 10
vim.opt.relativenumber = false
vim.opt.sessionoptions = "blank,buffers,curdir,folds,help,tabpages,winsize,winpos,terminal"
vim.opt.shiftround = true
vim.opt.showcmd = false
vim.opt.showmode = false
vim.opt.showtabline = 0
vim.opt.si = true
vim.opt.sidescrolloff = 8
vim.opt.signcolumn = "yes"
vim.opt.smartcase = true
vim.opt.smarttab = true
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.swapfile = false
vim.opt.termguicolors = true
vim.opt.timeoutlen = 300
vim.opt.title = true
vim.opt.undofile = true
vim.opt.undodir = vim.fn.stdpath("cache") .. "/undo"
vim.opt.undolevels = 1000
vim.opt.wildmenu = true
vim.opt.wildmode = "longest:full,full"
vim.opt.winminwidth = 5
vim.opt.wrap = true
vim.opt.writebackup = false
vim.opt.ch = 1
vim.opt.incsearch = true
vim.opt.updatetime = 100
vim.opt.foldmethod = "marker"
vim.opt.ruler = true
vim.o.scrolloff = 12
vim.o.shiftwidth = 4
vim.o.tabstop = 2
vim.o.cursorcolumn = true
vim.o.cursorline = true
vim.o.numberwidth = 2
vim.o.textwidth = 70
vim.o.softtabstop = 2
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.smartindent = false

local home = os.getenv("HOME")
vim.opt.runtimepath:append( home .. '/.local/bin/')
