-- Configs for enabling nvimtree
vim.g.loaded_netrw = 1
vim.g.loaded_netrwPlugin = 1
vim.opt.termguicolors = true

require("core.set")
require("core.keymaps")
require("core.augroup")
require("core.lazy")
require("core.lspconfig")
