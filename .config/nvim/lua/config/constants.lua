-- Neovim constants.

local constants = {}

-- The list of treesitter languages.
constants.TREESITTER_LANGUAGES = {
    "bash",
    "lua",
    "markdown",
    "markdown_inline",
    "typst"
}

-- The list of mason packages.
constants.MASON_PACKAGES = {
    "bashls",
    "harper-ls",
    "lua_ls",
    "marksman",
    "shellcheck",
    "tinymist",
    "typos-lsp"
}

-- The default PDF viewer.
constants.PDF_VIEWER = "zathura"

return constants
