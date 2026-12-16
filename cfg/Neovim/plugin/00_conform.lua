---@module "conform"
require('conform').setup({
    ---@type conform.setupOpts
    formatters_by_ft = {
        bash = { 'shfmt' },
        -- clangd LSP embeds clang-format, a code formatter for C/C++/C# and other languages
        -- Styling options can be controlled with .clang-format file
        -- https://clang.llvm.org/docs/ClangFormatStyleOptions.html
        c = { 'clang-format' },
        cpp = { 'clang-format' },
        groovy = { 'npm-groovy-lint' },
        java = { 'google-java-format' },
        javascript = { 'prettierd', 'prettier' },
        javascriptreact = { 'prettierd', 'prettier' },
        json = { 'jq' },
        kdl = { 'kdlfmt' },
        lua = { 'stylua' },
        markdown = { 'rumdl' },
        ps1 = { lsp_format = 'prefer' },
        python = { 'isort', 'black' },
        r = { lsp_format = 'prefer' }, -- REditorSupport/languageserver wraps styler internally
        rmd = { lsp_format = 'prefer' }, -- REditorSupport/languageserver wraps styler internally
        rust = { 'rustfmt' }, -- Installed via Rustup
        sh = { 'shfmt' },
        tex = { 'latexindent' }, -- Installed via pacman, texlive-binextra package
        typescript = { 'prettierd', 'prettier' },
        typescriptreact = { 'prettierd', 'prettier' },
        xml = { 'xmllint' }, -- Available by default on Arch Linux
    },

    formatters = {
        ['google-java-format'] = {
            -- Use 4 space indents per Android Open Source Project (AOSP), instead of 2 per Google Java Style Guide
            prepend_args = { '--aosp' },
        },
        rumdl = {
            -- https://rumdl.dev/rules/
            -- https://rumdl.dev/usage/cli/
            -- Apply rule MD010—use spaces instead of tabs—inside code blocks as well
            prepend_args = { '--config', 'MD010.code-blocks = true' },
        },
        -- shfmt man page
        -- https://github.com/mvdan/sh/blob/master/cmd/shfmt/shfmt.1.scd
        shfmt = {
            -- Google's Shell Style Guide
            -- https://google.github.io/styleguide/shellguide.html
            prepend_args = { '-i', '2', '-ci', '-bn' },
        },
        stylua = {
            prepend_args = { '--indent-type', 'Spaces', '--quote-style', 'AutoPreferSingle' },
        },
        xmllint = {
            -- https://gnome.pages.gitlab.gnome.org/libxml2/xmllint.html
            env = {
                XMLLINT_INDENT = '    ',
            },
        },
    },

    -- Setup autocommand for BufWritePre event
    format_on_save = {
        -- These options will be passed to conform.format()
        timeout_ms = 500,
        lsp_format = 'fallback',
    },

    stop_after_first = true,
})

-- See `:help gq`
vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
