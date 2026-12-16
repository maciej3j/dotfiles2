pcall(dofile, vim.fn.stdpath("config") .. "/local.lua")
require("vim._core.ui2").enable({ enable = true })

require("config.plugins")
require("config.options")
require("config.autocmds")
require("config.keymaps")
