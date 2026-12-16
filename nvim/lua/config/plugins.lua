vim.api.nvim_create_autocmd("PackChanged", {
    callback = function(ev)
        local name, kind = ev.data.spec.name, ev.data.kind
        if name == "nvim-treesitter" and (kind == "install" or kind == "update") then
            if not ev.data.active then
                vim.cmd.packadd("nvim-treesitter")
            end
            vim.cmd("TSUpdate")
        end
    end,
})

vim.pack.add({
    "https://github.com/windwp/nvim-autopairs",
    "https://github.com/folke/tokyonight.nvim",
    "https://github.com/lewis6991/gitsigns.nvim",
    "https://github.com/akinsho/bufferline.nvim",
    "https://github.com/nvim-lualine/lualine.nvim",
    "https://github.com/MagicDuck/grug-far.nvim",
    {
        src = "https://github.com/nvim-treesitter/nvim-treesitter",
        version = "main",
    },
    "https://github.com/neovim/nvim-lspconfig",
    "https://github.com/mason-org/mason.nvim",
    "https://github.com/mason-org/mason-lspconfig.nvim",
    "https://github.com/saghen/blink.lib",
    "https://github.com/saghen/blink.cmp",
    "https://github.com/nvim-tree/nvim-web-devicons",
    "https://github.com/folke/snacks.nvim",
    "https://github.com/folke/which-key.nvim",
    "https://github.com/folke/flash.nvim",
    { src = "https://github.com/mrcjkb/rustaceanvim", version = vim.version.range("^9") },
    "https://github.com/folke/trouble.nvim",
    "https://github.com/nvim-lua/plenary.nvim",
    "https://github.com/mikavilpas/yazi.nvim",
    "https://github.com/ellisonleao/gruvbox.nvim",
    "https://github.com/rebelot/kanagawa.nvim",
    "https://github.com/catppuccin/nvim",
    "https://github.com/stevearc/conform.nvim",
    "https://github.com/windwp/nvim-ts-autotag",
})
