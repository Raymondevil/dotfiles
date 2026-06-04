vim.g.mapleader = ","
local keymap = vim.keymap.set

-- Navegación y Archivos
keymap("n", "<leader>zz", ":tabnew ", {silent = true})
keymap("n", "<leader>xx", ":tabnew ~/.config/nvim/lua/", {silent = true})
keymap("n", "<leader>dd", ":tabnew ~/.config/nvim/init.lua<CR>", {silent = true}) -- Cambiado a init.lua
keymap("n", "<leader>xc", ":tabnew ~/.local/share/nvim/plugged/", {silent = true})
keymap("n", "<leader>se", ":source $MYVIMRC<CR>", {silent = true})
keymap("n", "<leader>p", ":PlugInstall<CR>")
keymap("n", "<leader><leader>", ":noh<CR>", {silent = true})

-- Buffers
keymap("n", "<Tab>$", ":bnext<CR>", {silent = true})
keymap("n", "<Tab>~", ":bprevious<CR>", {silent = true})

-- Terminal Splits
keymap("n", "<leader>$s", "<C-w>s<C-w>j:terminal<CR>:set nonumber<CR>a")
keymap("n", "<leader>$v", "<C-w>v<C-w>l:terminal<CR>:set nonumber<CR>a")
keymap("n", "<SPACE>c", ":FzfLua colorscheme", {silent = true})

-- Colores e Interfaz
keymap("n", "<A-w>", "24<C-w>+")
vim.api.nvim_create_autocmd("TextYankPost", {
  desc = "Highlight when yanking text",
                            group = vim.api.nvim_create_augroup("kickstart-highlight-yank", { clear = true }),
                            callback = function()
                            vim.highlight.on_yank()
                            end,
})
