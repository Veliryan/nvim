return
{ -- NOTE: Lazy and Priority must be set, for the colorscheme to be available
    {
        "scottmckendry/cyberdream.nvim", -- Great for Transparency
        lazy = false,
        priority = 1000,
        opts =
        {
            transparent = true,
            borderless_pickers = true,
            extension =
            {
                telescope = true,
                notify = true,
                mini = true,
            },
        },
    },
    {
        "bluz71/vim-moonfly-colors", -- Great Normal Colorscheme
        name = "moonfly",
        lazy = false,
        priority = 1000,
    },
}
