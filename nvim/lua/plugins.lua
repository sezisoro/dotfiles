return {
	-- Aesthetics
	{ "folke/trouble.nvim", enabled = true, opts = {} },
	-- Search & Nav
	{ "nvim-lua/plenary.nvim", enabled = true, lazy = true },
	{ "nvim-telescope/telescope-file-browser.nvim", enabled = true },
	{ "nvim-telescope/telescope.nvim", enabled = true },
	{ "nvim-tree/nvim-tree.lua", enabled = true },
	-- LSP Configurations
	{ "neovim/nvim-lspconfig", enabled = true }, -- Collection of configurations for built-inLSP client
	{ "mason-org/mason.nvim", enabled = true, config = true },
	{ "mason-org/mason-lspconfig.nvim", enabled = true },
	-- Autocompletion plugin
	{ "hrsh7th/nvim-cmp", enabled = true }, -- Autocompletion plugin
	{ "hrsh7th/cmp-nvim-lsp", enabled = true }, -- LSP source for nvim-cmp
	{ "hrsh7th/cmp-buffer", enabled = true }, -- Buffer completions
	-- Snippet engine and snippet collection
	--{ "L3MON4D3/LuaSnip", enabled = false }, -- Snippet engine
	--{ "saadparwaiz1/cmp_luasnip", enabled = false }, -- Snippets source for nvim-cmp
	--{ "rafamadriz/friendly-snippets", enabled = false }, -- Abunch of snippets to use
	-- Code Env
	{ "hedyhli/outline.nvim", enabled = true },
}
