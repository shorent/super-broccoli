-- options
vim.g.mapleader = " "
vim.g.maplocalleader = "\\"
vim.o.number = true
vim.o.relativenumber = true
vim.o.colorcolumn = "100"
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2
vim.o.expandtab = true
vim.o.autoindent = true
vim.o.wrap = false
vim.o.mouse = ""
vim.o.scrolloff = 8
vim.o.cursorline = true
vim.o.signcolumn = "yes:1"
-- vim.diagnostic.config({ virtual_text = true })

-- plugins
vim.pack.add({
  { src = "https://github.com/navarasu/onedark.nvim" }, -- colorscheme
  { src = "https://github.com/saghen/blink.cmp", version = "v1.10.2" }, -- completion
})

-- colorscheme
require('onedark').setup {
  style = 'darker'
}
vim.cmd("colorscheme onedark")

-- completion
require('blink.cmp').setup({
  keymap = {
    preset = 'default',
    ['<Tab>'] = { 
      function(cmp)
        if cmp.snippet_active() then return cmp.accept()
        else return cmp.select_and_accept() end
      end,
      'snippet_forward', 
      'fallback' 
    },
  },
  appearance = {
    nerd_font_variant = 'mono'
  },
  completion = {
    menu = { auto_show = false },
    keyword = { range = 'full' },
    documentation = { auto_show = false },
    ghost_text = { enabled = true },
    list = {
      selection = {
        preselect = true, 
        auto_insert = false
      }
    }
  },
  sources = {
    default = {
      'lsp',
      'path',
      'snippets',
      'buffer'
    }
  },
  fuzzy = { 
    implementation = 'prefer_rust_with_warning',
    sorts = {
      'exact',
      'score',
      'sort_text'
    }
  },
  cmdline = {
    enabled = true,
    keymap = { preset = 'inherit' },
    sources = { 'buffer', 'cmdline' },
    completion = {
      menu = { auto_show = false },
      list = {
        selection = { preselect = true, auto_insert = false }
      },
      ghost_text = { enabled = true },
    },
  }
})

-- lsp
vim.lsp.enable({
  'lua_ls'
})
