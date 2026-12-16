require("conform").setup({
    formatters_by_ft = {
        lua = { "stylua" },
        rust = { "rustfmt" },
        javascript = { "prettierd" },
        typescript = { "prettierd" },
        typescriptreact = { "prettierd" },
        javascriptreact = { "prettierd" },
        htmldjango = { "djlint" },
        html = { "djlint" },
        css = { "prettierd" },
        scss = { "prettierd" },
    },
})
