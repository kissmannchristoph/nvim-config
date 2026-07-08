require("nvim-treesitter").setup {
  ensure_installed = {
    "bash",
    "cpp",
    "css",
    "dart",
    "go",
    "html",
    "javascript",
    "json",
    "lua",
    "python",
    "rust",
    "scss",
    "toml",
    "typescript",
    "vim",
    "vue",
    "yaml",
    "markdown",
    "markdown_inline",
  },
  ignore_install = {}, -- List of parsers to ignore installing
  highlight = {
    enable = true, -- false will disable the whole extension
    disable = { "help", "markdown", "markdown_inline" }, -- list of language that will be disabled
  },
}
