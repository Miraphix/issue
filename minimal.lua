-- Run this file as `nvim --clean -u minimal.lua`

for name, url in pairs {
  nvim_treesitter = 'https://github.com/nvim-treesitter/nvim-treesitter',
} do
  local install_path = vim.fn.fnamemodify('nvim_issue/' .. name, ':p')
  if vim.fn.isdirectory(install_path) == 0 then
    vim.fn.system { 'git', 'clone', '--depth=1', url, install_path }
  end
  vim.opt.runtimepath:append(install_path)
end

vim.cmd('runtime! plugin/nvim-treesitter.lua')

require('nvim-treesitter').setup {
  install_dir = vim.fn.stdpath('data') .. '/site'
}
require('nvim-treesitter').install { 'haskell' }

vim.lsp.config["hls"] = {
  cmd = { "haskell-language-server-wrapper", "--lsp" }
}
vim.lsp.enable("hls")
vim.keymap.set("n", "K", vim.lsp.buf.hover, {})
