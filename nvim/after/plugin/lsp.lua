-- Serwery LSP (zainstalowane w systemie): lua-language-server bash-language-server ruff ty docker-language-server taplo markdown-oxide yaml-language-server vscode-langservers-extracted typescript-language-server rust-analyzer

vim.lsp.config("*", {
	capabilities = require("blink.cmp").get_lsp_capabilities(),
})

vim.lsp.config("lua_ls", {
	settings = { Lua = { telemetry = { enable = false } } },
})

vim.filetype.add({
	filename = {
		["docker-compose.yml"] = "yaml.docker-compose",
		["docker-compose.yaml"] = "yaml.docker-compose",
		["compose.yml"] = "yaml.docker-compose",
		["compose.yaml"] = "yaml.docker-compose",
	},
})

vim.lsp.enable({
	"lua_ls",
	"bashls",
	"ruff",
	"ty",
	"docker_language_server",
	"taplo",
	"markdown_oxide",
	"yamlls",
	"html",
	"cssls",
	"ts_ls",
})
