-- $HOME/.config/nvim/lua/lspconfigs/ts.lua
-- arch package name: typescript-language-server

local capabilities = vim.lsp.protocol.make_client_capabilities()

capabilities.textDocument.linkedEditingRange = {
    dynamicRegistration = false,
}

vim.lsp.config('ts_ls', {
    cmd = { 'typescript-language-server', '--stdio' },

    filetypes = {
        'javascript',
        'javascriptreact',
        'typescript',
        'typescriptreact',
    },

    root_dir = function(bufnr, on_dir)
        local root = vim.fs.root(bufnr, {
            '.git',
            'tsconfig.json',
            'jsconfig.json',
            'package.json',
            'pnpm-workspace.yaml',
            'package-lock.json',
            'yarn.lock',
            'pnpm-lock.yaml',
            'bun.lock',
            'bun.lockb',
        })

        on_dir(root or vim.fn.getcwd())
    end,

    capabilities = capabilities,

    init_options = {
        hostInfo = 'neovim',

        preferences = {
            includeInlayParameterNameHints = 'all',
            includeInlayParameterNameHintsWhenArgumentMatchesName = false,

            includeInlayFunctionParameterTypeHints = true,

            includeInlayVariableTypeHints = true,
            includeInlayVariableTypeHintsWhenTypeMatchesName = false,

            includeInlayPropertyDeclarationTypeHints = true,

            includeInlayFunctionLikeReturnTypeHints = true,

            includeInlayEnumMemberValueHints = true,
        },
    },
})

vim.lsp.enable('ts_ls')
