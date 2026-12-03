return {
	{
		'mason-org/mason.nvim',
		opts_extend = { 'ensure_installed' },
		opts = {
			ensure_installed = {
				'biome',
				'ruff', --'pyright',
				'rumdl',
				'stylua',
				'ty',
			},
		},
	},

	{
		'neovim/nvim-lspconfig',
		event = { 'BufReadPre', 'BufNewFile' },
		dependencies = {
			'mason.nvim',
			{ 'mason-org/mason-lspconfig.nvim', config = function() end },
		},
		opts_extend = { 'servers.*.keys' },
		opts = {
			servers = {
				-- Lua
				stylua = { enabled = true },
				-- Markdown
				rumdl = { enabled = true },
				-- Python
				ruff = { enabled = true },
				ty = { enabled = true },
				-- Web general
				biome = { enabled = true },
				-- Begone
				lua_ls = { enabled = false, mason = false },
			},
		},
	},
}
