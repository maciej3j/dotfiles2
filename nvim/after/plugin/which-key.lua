require("which-key").setup({})
require("which-key").add({
	{ "<leader>c", group = "Kod (LSP)" },
	{ "<leader>h", group = "Git (Hunks)" },
	{ "<leader>t", group = "Przełączniki (Toggle)" },
	{ "<leader>w", group = "Okna" },
	{ "<leader>X", group = "Trouble" },
	{ "]", group = "Następny" },
	{ "[", group = "Poprzedni" },
})
