-- The Pack configuration file.

vim.pack.add({
    -- To add automatic completion.
    { src = "https://github.com/saghen/blink.cmp" },
    -- To enable blink.
    { src = "https://github.com/saghen/blink.lib" },
    -- To view Git changes.
    { src = "https://github.com/lewis6991/gitsigns.nvim" },
    -- To configure the status line.
    { src = "https://github.com/nvim-lualine/lualine.nvim" },
    -- To install LSP servers.
    { src = "https://github.com/mason-org/mason.nvim" },
    -- To enable LSP servers automatically.
    { src = "https://github.com/mason-org/mason-lspconfig.nvim" },
    -- To install and update LSP packages automatically.
    { src = "https://github.com/WhoIsSethDaniel/mason-tool-installer.nvim" },
    -- To enable smooth scrolling.
    { src = "https://github.com/karb94/neoscroll.nvim" },
    -- To add a colorscheme.
    { src = "https://github.com/catppuccin/nvim" },
    -- To use the latest LSP configuration files automatically.
    { src = "https://github.com/neovim/nvim-lspconfig" },
    -- To view the file explorer.
    { src = "https://github.com/nvim-tree/nvim-tree.lua" },
    -- To parse code.
    { src = "https://github.com/nvim-treesitter/nvim-treesitter" },
    -- To use telescope.
    { src = "https://github.com/nvim-lua/plenary.nvim" },
    -- To view markdown.
    { src = "https://github.com/MeanderingProgrammer/render-markdown.nvim" },
    -- To search files.
    { src = "https://github.com/nvim-telescope/telescope.nvim" },
    -- To update vim plugins automatically.
    { src = "https://github.com/swaits/tiny-packupdate.nvim" }
})

require("plugins.blink")
require("plugins.catppuccin")
require("plugins.lspconfig")
require("plugins.lualine")
require("plugins.mason")
require("plugins.mason-lspconfig")
require("plugins.mason-tool-installer")
require("plugins.neoscroll")
require("plugins.render-markdown")
require("plugins.tiny-packupdate")
require("plugins.telescope")
require("plugins.tree")
require("plugins.treesitter")
