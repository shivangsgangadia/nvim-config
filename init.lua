require('options')
require('keymaps')
require('plugins.lazy')
require('plugins.keymaps')
require('plugins.options')
-- require('lualine').setup()

require('lualine').setup {
  options = { theme  = 'gruvbox_dark' },
}
require('bamboo').load()


vim.lsp.config(
    'pyright', {
        settings = {
            python = {
                pythonPath = vim.fn.exepath("python3")
            },
        },
    }
)
vim.lsp.enable({'pyright', 'arduino-language-server', 'clangd'})


