local cmp = require'cmp'
local cmp_autopairs = require('nvim-autopairs.completion.cmp')
    -- Global setup.
    cmp.setup({
      snippet = {
        expand = function(args)
            require('luasnip').lsp_expand(args.body) -- For `luasnip` users.
          -- cmp.resubscribe({ "TextChangedI", "TextChangedP" })
          -- require("cmp.config").set_onetime({ sources = {} })
        end,
      },
      window = {
        -- completion = cmp.config.window.bordered(),
        -- documentation = cmp.config.window.bordered(),
      },
mapping = cmp.mapping.preset.insert({
        ['<Up>'] = cmp.mapping.scroll_docs(-4),
        ['<Down>'] = cmp.mapping.scroll_docs(4),
        ['<C-Space>'] = cmp.mapping.complete(),
        ['<CR>'] = cmp.mapping.confirm({ select = true }),
            ["<Tab>"] = cmp.mapping(
            function(fallback)
        if cmp.visible() then
          cmp.select_next_item()
        else
          fallback()
        end
      end
  )
      }),

      sources = cmp.config.sources({
        { name = 'nvim_lsp' },
        { name = 'buffer' },
        { name = 'cmdline' },
         { name = 'path' },
        { name = 'luasnip' }, -- For luasnip users.
        { name = 'luasnip_choice' },
      })
})
    -- `/` cmdline setup.
    cmp.setup.cmdline('/', {
      mapping = cmp.mapping.preset.cmdline(),
      sources = {
        { name = 'buffer' }
      }
    })

    -- `:` cmdline setup.
    cmp.setup.cmdline(':', {
      mapping = cmp.mapping.preset.cmdline(),
      sources = cmp.config.sources({
        { name = 'path' }
      }, {
        { name = 'cmdline' }
      }),
      matching = { disallow_symbol_nonprefix_matching = false }
    })

    local handlers = require('nvim-autopairs.completion.handlers')
    cmp.event:on(
      'confirm_done',
      cmp_autopairs.on_confirm_done({
        filetypes = {
          -- "*" is a alias to all filetypes
          ["*"] = {
            ["("] = {
              kind = {
                cmp.lsp.CompletionItemKind.Function,
                cmp.lsp.CompletionItemKind.Method,
              },
              handler = handlers["*"]
            }
          },
          lua = {
            ["("] = {
              kind = {
                cmp.lsp.CompletionItemKind.Function,
                cmp.lsp.CompletionItemKind.Method
              },
              ---@param char string
              ---@param item table item completion
              ---@param bufnr number buffer number
              ---@param rules table
              ---@param commit_character table<string>
              handler = function(char, item, bufnr, rules, commit_character)
                -- Your handler function. Inspect with print(vim.inspect{char, item, bufnr, rules, commit_character})
              end
            }
          },
          -- Disable for tex
          tex = false
        }
      })
    )
local lsp_servers = {
    "bash_ls",
    "html",
    "json",
    "lua_ls",
    "pyright",
    "typescript",
    "yaml",
    "typescript-lsp"
}

local lsp_capabilities = require("cmp_nvim_lsp").default_capabilities(vim.lsp.protocol.make_client_capabilities())

local function on_attach(client, bufnr)
    local bufopts = {noremap = true, silent = true, buffer = bufnr}
    vim.keymap.set("n", "K", vim.lsp.buf.hover, bufopts)
    vim.keymap.set("n", "<leader>gd", vim.lsp.buf.definition, bufopts)
    vim.keymap.set("n", "<leader>gr", vim.lsp.buf.references, bufopts)
    vim.keymap.set("n", "<leader>gi", vim.lsp.buf.implementation, bufopts)
    vim.keymap.set("n", "<leader>rn", vim.lsp.buf.rename, bufopts)
    vim.keymap.set("n", "<leader>ca", vim.lsp.buf.code_action, bufopts)
    vim.keymap.set(
        "n",
        "<leader>e",
        function()
            vim.diagnostic.open_float(nil, {focusable = true})
        end,
        bufopts
    )
end

vim.lsp.config(
    "lua_ls",
    {
        cmd = {"/data/data/com.termux/files/usr/bin/lua-language-server"},
        filetypes = {"lua"},
        settings = {
            Lua = {
               diagnostics = {globals = {"vim"}},
               workspace = {library = vim.api.nvim_get_runtime_file("", false), checkThirdParty = false},
               telemetry = {enable = false}
            }
        }
    }
)

vim.lsp.config(
    "typescript",
    {
        cmd = {"typescript-language-server", "--stdio"},
        filetypes = {"javascript", "javascriptreact", "typescript", "typescriptreact"},
        init_options = {preferences = {importModuleSpecifierPreference = "relative"}}
    }
)

--vim.lsp.config(
 --   "bash_ls",
--    {
--        --cmd = {"/data/data/com.termux/files/usr/bin/bash-language-server", "start"},
--        cmd = {"bash-language-server", "start"},
--        filetypes = {"bash", "sh"}
--    }
--)
vim.lsp.config(
    "typescript-lsp",
    {
        cmd = {"typescript-lsp", "--studio"},
        filetypes = {"tsx", "jsx"}
    }
)

vim.lsp.config(
    "html",
    {
        cmd = {"vscode-html-language-server", "--stdio"},
        filetypes = {"html"}
    }
)

vim.lsp.config(
    "json",
    {
        cmd = {"vscode-json-language-server", "--stdio"},
        filetypes = {"json"}
    }
)

vim.lsp.config(
    "pyright",
    {
        cmd = {"pyright-langserver", "--stdio"},
        settings = {
            python = {
                analysis = {autoSearchPaths = true, useLibraryCodeForTypes = true, diagnosticMode = "openFilesOnly"}
            }
        }
    }
)

vim.lsp.config(
    "yaml",
    {
        cmd = {"yaml-language-server", "--stdio"},
        filetypes = {"yaml"}
    }
)

vim.lsp.enable(lsp_servers)
-- Establece el tiempo de espera a 300ms (0.3 segundos)
--vim.opt.updatetime = 300

--vim.o.signcolumn = "yes"
vim.diagnostic.config({virtual_text = false, underline = false})

