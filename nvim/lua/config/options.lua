vim.g.mapleader = " "
vim.g.maplocalleader = " "

vim.opt.number = true
vim.opt.relativenumber = true
vim.opt.cursorline = true
vim.opt.wrap = false
vim.opt.scrolloff = 8
vim.opt.sidescrolloff = 8
vim.opt.tabstop = 4
vim.opt.shiftwidth = 4
vim.opt.softtabstop = 4
vim.opt.expandtab = true
vim.opt.smartcase = true
vim.opt.ignorecase = true
vim.opt.showmatch = true
vim.opt.completeopt = "menuone,noinsert,noselect"
vim.opt.showmode = false
vim.opt.pumheight = 10
vim.opt.pumblend = 10
vim.opt.synmaxcol = 300
vim.opt.guicursor = "n-v-c:block-Cursor,i:ver25-Cursor"
vim.opt.fillchars = { eob = " " }
vim.opt.undofile = true
vim.opt.updatetime = 200
vim.opt.timeoutlen = 500
vim.opt.iskeyword:append("-")
vim.opt.mouse = "a"
vim.opt.clipboard = "unnamedplus"
vim.opt.foldmethod = "expr"
vim.opt.foldexpr = "v:lua.vim.treesitter.foldexpr()"
vim.opt.foldlevel = 99
vim.opt.splitbelow = true
vim.opt.splitright = true
vim.opt.wildmode = "longest:full,full"
vim.opt.diffopt:append("iwhite")
vim.opt.colorcolumn = "80"
vim.opt.belloff = "all"

vim.diagnostic.config({ virtual_text = true, virtual_lines = false, update_in_insert = false })
