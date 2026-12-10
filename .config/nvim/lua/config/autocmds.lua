-- Neovim autocommands.

local constants = require("config.constants")
local helpers = require("config.helpers")
local treeUtils = require("nvim-tree.utils")
local treeApi = require("nvim-tree.api").tree

-- Open the tree on startup.
vim.api.nvim_create_autocmd("VimEnter", {
    group = vim.api.nvim_create_augroup("Open tree", { clear = true }),
    callback = function()
        helpers.update_pack_daily()
        if not treeUtils.is_nvim_tree_buf() then
            treeApi.toggle({ focus = false })
        end
    end
})

-- Update all treesitter parsers after a treesitter update.
vim.api.nvim_create_autocmd("PackChanged", {
    group = vim.api.nvim_create_augroup("Update treesitter", { clear = true }),
    callback = function(event)
        local package = event.data.spec.name
        local operation = event.data.kind
        if package == "nvim-treesitter" and operation == "update" then
            vim.cmd("TSUpdate")
        end
    end
})

-- Enable treesitter features for specified filetypes.
vim.api.nvim_create_autocmd("FileType", {
    group = vim.api.nvim_create_augroup("Enable treesitter", { clear = true }),
    pattern = constants.TREESITTER_LANGUAGES,
    callback = function()
        -- Enable highlighting.
        vim.treesitter.start()
        -- Enable indentation.
        vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
    end
})

-- Show diagnostics on hover.
vim.api.nvim_create_autocmd("CursorHold", {
    group = vim.api.nvim_create_augroup("Show diagnostics", { clear = true }),
    callback = function()
        vim.diagnostic.open_float()
    end
})

-- Format the file on save.
vim.api.nvim_create_autocmd("BufWritePre", {
    group = vim.api.nvim_create_augroup("Format file", { clear = true }),
    callback = function()
        -- Set async to false to ensure the file is formatted before saving it.
        vim.lsp.buf.format { async = false }
    end,
})
