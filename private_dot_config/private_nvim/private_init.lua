local data_dir = vim.fn.stdpath('data')
if vim.fn.empty(vim.fn.glob(data_dir .. '/site/autoload/plug.vim')) == 1 then
  vim.cmd('silent !curl -fLo ' .. data_dir .. '/site/autoload/plug.vim --create-dirs https://raw.githubusercontent.com/junegunn/vim-plug/master/plug.vim')
  vim.o.runtimepath = vim.o.runtimepath
  vim.cmd('autocmd VimEnter * PlugInstall --sync | source $MYVIMRC')
end

local vim = vim
local Plug = vim.fn['plug#']

vim.call('plug#begin')

-- Plug("nvim-treesitter/nvim-treesitter", {["do"] = ":TSUpdate"})
Plug("nvim-lualine/lualine.nvim")
Plug("nvim-tree/nvim-web-devicons")

Plug("nvim-lua/plenary.nvim")
Plug("akinsho/bufferline.nvim")
Plug("folke/which-key.nvim")

Plug("nvim-mini/mini.icons")
Plug("junegunn/fzf.vim")
Plug("windwp/nvim-autopairs")
Plug("neovim/nvim-lspconfig")
Plug("hrsh7th/cmp-nvim-lsp")
Plug("hrsh7th/cmp-buffer")
Plug("hrsh7th/cmp-path")
Plug("hrsh7th/cmp-cmdline")
Plug("hrsh7th/nvim-cmp")
Plug("L3MON4D3/LuaSnip", {["do"] = "make install_jsregexp"})
Plug("uga-rosa/ccc.nvim")
Plug("saadparwaiz1/cmp_luasnip")
Plug("L3MON4D3/cmp-luasnip-choice")

Plug("mason-org/mason-registry")
Plug("mason-org/mason.nvim")
Plug("mason-org/mason-lspconfig.nvim")
Plug("mason-org/mason-system-registry")
Plug("ibhagwan/fzf-lua")
Plug("folke/noice.nvim")
Plug("MunifTanjim/nui.nvim")
Plug("rcarriga/nvim-notify")
Plug("vifm/vifm.vim")
Plug('iamcco/markdown-preview.nvim', { ['do'] = function()
    vim.fn['mkdp#util#install']()
end
})

Plug('junegunn/seoul256.vim')
Plug("tronikelis/ts-autotag.nvim")
--Plug("tomiis4/BufferTabs.nvim")
Plug('rktjmp/lush.nvim')
vim.call('plug#end')


require("config")
require("plug")
