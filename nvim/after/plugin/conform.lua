require("conform").setup({
    formatters_by_ft = {
        lua = { "stylua" },
        python = { "ruff" },
        rust = { "rustfmt" },
        javascript = { "prettier" },
        typescript = { "prettier" },
        typescriptreact = { "prettier" },
        javascriptreact = { "prettier" },
        htmldjango = { "djlint" },
        html = { "djlint" },
        css = { "prettier" },
        scss = { "prettier" },
    },
    format_on_save = function(bufnr)
        local ignore_filetypes = { "python", "markdown" }
        if vim.tbl_contains(ignore_filetypes, vim.bo[bufnr].filetype) then
            return
        end

        return { timeout_ms = 500, lsp_format = "fallback" }
    end,
})
