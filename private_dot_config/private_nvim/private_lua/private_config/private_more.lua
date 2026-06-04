vim.o.foldmethod = 'expr'

-- Default to treesitter folding

vim.o.foldexpr = 'v:lua.vim.treesitter.foldexpr()'

-- Prefer LSP folding if client supports it

vim.api.nvim_create_autocmd('LspAttach', {

  callback = function(ev)

    local client = vim.lsp.get_client_by_id(ev.data.client_id)

    if client:supports_method('textDocument/foldingRange') then

      local win = vim.api.nvim_get_current_win()

      vim.wo[win][0].foldexpr = 'v:lua.vim.lsp.foldexpr()'

    end

  end,

})
vim.api.nvim_create_autocmd('LspNotify', {

  callback = function(ev)

    if ev.data.method == 'textDocument/didOpen' then

      vim.lsp.foldclose('imports', vim.fn.bufwinid(ev.buf))

    end

  end,

})
