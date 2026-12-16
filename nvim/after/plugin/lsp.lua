require("mason").setup({})

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
	settings = {
		Lua = {
			diagnostics = { globals = { "vim" } },
			telemetry = { enable = false },
		},
	},
})

require("mason-lspconfig").setup({
	ensure_installed = { "lua_ls", "bashls", "ruff", "ty" },
	automatic_enable = true,
})
