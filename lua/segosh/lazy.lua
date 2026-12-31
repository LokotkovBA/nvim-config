-- Bootstrap lazy.nvim
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
if not (vim.uv or vim.loop).fs_stat(lazypath) then
    local lazyrepo = "https://github.com/folke/lazy.nvim.git"
    local out = vim.fn.system({ "git", "clone", "--filter=blob:none", "--branch=stable", lazyrepo, lazypath })
    if vim.v.shell_error ~= 0 then
        vim.api.nvim_echo({
            { "Failed to clone lazy.nvim:\n", "ErrorMsg" },
            { out, "WarningMsg" },
            { "\nPress any key to exit...", "ErrorMsg" },
        }, true, {})
        vim.fn.getchar()
        os.exit(1)
    end
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
    {
        "nvim-telescope/telescope.nvim",
        tag = "v0.2.1",
        dependencies = {
            "nvim-lua/plenary.nvim",
            { "nvim-telescope/telescope-fzf-native.nvim", build = "make" },
        },
    },
    { "nvim-telescope/telescope-file-browser.nvim", dependencies = { "nvim-telescope/telescope.nvim" } },
    "AstroNvim/astrotheme",
    {
        "folke/trouble.nvim",
        config = function()
            require("trouble").setup {
                icons = false,
            }
        end,
    },
    "folke/tokyonight.nvim",
    { "catppuccin/nvim", name = "catppuccin" },
    {
        "nvim-treesitter/nvim-treesitter",
        branch = "main",
        build = ":TSUpdate",
        dependencies = {
            {
                "nvim-treesitter/nvim-treesitter-context",
                opts = {
                    max_lines = 4,
                    multiline_threshold = 2,
                },
            },
            "nvim-treesitter/nvim-treesitter-textobjects",
        },
    },
    "ThePrimeagen/vim-be-good",
    { "ThePrimeagen/harpoon", branch = "harpoon2", dependencies = { "nvim-lua/plenary.nvim" } },
    "mbbill/undotree",
    {
        "VonHeikemen/lsp-zero.nvim",
        branch = "v3.x",
        dependencies = {
            -- LSP Support
            "neovim/nvim-lspconfig",
            "williamboman/mason.nvim",
            "williamboman/mason-lspconfig.nvim",

            -- Autocompletion
            "hrsh7th/nvim-cmp",
            "hrsh7th/cmp-nvim-lsp",
            "L3MON4D3/LuaSnip",
        },
    },
    {
        "windwp/nvim-ts-autotag",
        config = function()
            require("nvim-ts-autotag").setup()
        end,
    },
    "hrsh7th/cmp-path",
    "hrsh7th/cmp-buffer",
    "hrsh7th/cmp-nvim-lua",
    "saadparwaiz1/cmp_luasnip",
    {
        "windwp/nvim-autopairs",
        config = function()
            require("nvim-autopairs").setup {}
        end,
    },
    {
        "filipdutescu/renamer.nvim",
        branch = "master",
        dependencies = { "nvim-lua/plenary.nvim" },
    },
    "numToStr/Comment.nvim",
    "nvim-tree/nvim-web-devicons",
    "nvim-lua/plenary.nvim",
    "MunifTanjim/nui.nvim",
    {
        "nvim-neo-tree/neo-tree.nvim",
        branch = "v3.x",
        dependencies = {
            "nvim-lua/plenary.nvim",
            "nvim-tree/nvim-web-devicons",
            "MunifTanjim/nui.nvim",
        },
    },
    "lewis6991/gitsigns.nvim",
    {
        "nvim-lualine/lualine.nvim",
        dependencies = { "nvim-tree/nvim-web-devicons" },
    },
    "tpope/vim-fugitive",
    { "nvimtools/none-ls.nvim", dependencies = { "nvim-lua/plenary.nvim" } },
    { "MunifTanjim/prettier.nvim", dependencies = { "nvimtools/none-ls.nvim" } },
    {
        "kylechui/nvim-surround",
        version = "*",
        config = function()
            require("nvim-surround").setup({})
        end,
    },
    "f-person/git-blame.nvim",
    {
        "utilyre/barbecue.nvim",
        version = "*",
        dependencies = {
            "SmiteshP/nvim-navic",
            "nvim-tree/nvim-web-devicons",
        },
        config = function()
            require("barbecue").setup({
                attach_navic = false,
            })
        end,
    },
    "lukas-reineke/indent-blankline.nvim",
    "UrsaDK/vim-illuminate",
    "NvChad/nvim-colorizer.lua",
    {
        "folke/todo-comments.nvim",
        dependencies = "nvim-lua/plenary.nvim",
        config = function()
            require("todo-comments").setup {}
        end,
    },
    "ray-x/aurora",
    { "Everblush/nvim", name = "everblush" },
    "rktjmp/lush.nvim",
    "kartikp10/noctis.nvim",
    "christoomey/vim-tmux-navigator",
    "cormacrelf/dark-notify",
    {
        "pmizio/typescript-tools.nvim",
        dependencies = { "nvim-lua/plenary.nvim" },
    },
    {
        "mfussenegger/nvim-dap",
        dependencies = {
            "nvim-neotest/nvim-nio",
            "rcarriga/nvim-dap-ui",
            {
                "ownself/nvim-dap-unity",
                build = function()
                    require("nvim-dap-unity").install()
                end,
            },
        },
        config = function()
            local dap = require("dap")
            dap.configurations.cs = dap.configurations.cs or {}
            vim.list_extend(dap.configurations.cs, {
                {
                    name = "Unity Debugger",
                    type = "coreclr",
                    request = "attach",
                    program = function()
                        return vim.fn.input("Path to Unity exe or pid", vim.fn.getcwd(), "file")
                    end,
                },
            })
        end,
    },
    {
        "nvim-flutter/flutter-tools.nvim",
        dependencies = {
            "nvim-lua/plenary.nvim",
        },
        config = function()
            require("flutter-tools").setup({
                enableSdkFormatter = true,
            })
        end,
    },
    {
        "sidlatau/flutter-icons.nvim",
        dependencies = { "folke/snacks.nvim" },
        config = function()
            require("snacks").setup({ image = { enabled = true } })

            require("flutter-icons").setup({
                -- builtin_icons = true,   -- also render Icons.* (not just Symbols.*)
                -- color = nil,            -- "#rrggbb"; nil follows the Normal fg
                -- png_size = 64,          -- source PNG px (display is one text row)
                -- virtual_text = true,    -- auto-enable inline icons in Dart source
            })
        end,
    },
    "stevearc/conform.nvim",
})
