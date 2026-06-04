local popup_format = { "{level} ", "{date} ", "{event}", { "{kind}", before = { ".", hl_group = "NoiceFormatKind" } }, " ", 
  "{title} ", "{cmdline} ", "\n", "{message}" }

require("noice").setup({
  health = { checker = true },
  lsp = {
    override = {
      ["vim.lsp.util.convert_input_to_markdown_lines"] = false,
      ["vim.lsp.util.stylize_markdown"] = false,
      ["cmp.entry.get_documentation"] = false,
    },
  },
  signature = {
    enabled = true,
    auto_open = {
      enabled = true,
      trigger = true,
      luasnip = true,
      throttle = 50,
    },
  },
  documentation = {
    view = "hover",
    opts = {
      lang = "markdown",
      replace = true,
      render = "plain",
      format = { "{message}" },
      win_options = { concealcursor = "n", conceallevel = 3 },
    },
  },
  cmdline = {
    enabled = true,
    view = "cmdline_popup",
    format = {
      cmdline = { pattern = "^:", icon = "", lang = "vim" },
      search_down = { kind = "search", pattern = "^/", icon = " ", lang = "regex" },
      search_up = { kind = "search", pattern = "^%?", icon = " ", lang = "regex" },
      filter = { pattern = "^:%s*!", icon = "$", lang = "bash" },
      lua = { pattern = { "^:%s*lua%s+", "^:%s*lua%s*=%s*", "^:%s*=%s*" }, icon = "", lang = "lua" },
      help = { pattern = "^:%s*he?l?p?%s+", icon = "" },
      input = {},
    },
  },
  routes = {
    {
      filter = {
        event = "msg_show",
        any = {
          { find = "%d+L, %d+B" },
          { find = "; after #%d+" },
          { find = "; before #%d+" },
        },
      },
      view = "mini",
    },
    {
      filter = { event = "msg_show", any = { { find = "}" } } },
      opts = { format = popup_format, win_options = { wrap = false } },
      view = "popup",
    },
    {
      filter = { event = "notify", any = { { min_length = 200 }, { min_height = 2 } } },
      opts = { format = popup_format, win_options = { wrap = true } },
      view = "popup",
    },
    { filter = { event = "notify" }, view = "notify" },
  },
  presets = {
    bottom_search = true,
    command_palette = true,
    long_message_to_split = true,
    inc_rename = true,
    lsp_doc_border = false,
  },
  commands = { all = { view = "split", opts = { enter = true, format = "details" }, filter = {} } },
  views = {
    popup = {
      size = { width = "70%", height = "50%" },
      format = { "{message}" },
      buf_options = { buftype = "nofile", filetype = "lua" },
      win_options = { wrap = false },
    },
    notify = {
      buf_options = { buftype = "nofile", filetype = "lua" },
      win_options = { wrap = false },
    },
    split = {
      buf_options = { buftype = "nofile", filetype = "lua" },
      win_options = { wrap = false },
    },
    hover = {
      border = { style = "rounded" },
      size = { max_width = 80 },
    },
  },
})

-- Mapeo de teclas (S-Enter en modo comando)
vim.keymap.set("c", "<S-Enter>", function()
  require("noice").redirect(vim.fn.getcmdline())
end, { desc = "Redirect Cmdline" })
