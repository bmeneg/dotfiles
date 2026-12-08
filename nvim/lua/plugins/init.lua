return {
	-- appearance
	{ 'flazz/vim-colorschemes' },
	{ 'folke/tokyonight.nvim' },
	{ 'NLKNguyen/papercolor-theme' },
	{
		'vim-airline/vim-airline',
		dependencies = { 'vim-airline/vim-airline-themes' },
		init = function ()
			vim.g.airline_theme = 'base16_gruvbox_dark_pale'
		end
	},
	{ 'edkolev/tmuxline.vim' },
	{ 'ryanoasis/vim-devicons' },
	-- coding styles
	{
		'editorconfig/editorconfig-vim',
		init = function ()
			vim.g.EditorConfig_max_line_indicator = 'none'
		end
	},
	{
		'gregkh/kernel-coding-style',
		init = function ()
			vim.g.linuxsty_patterns = { "/usr/src/", "/home/bmeneg/git/linux" }
		end
	},
	-- git integration
	{ 'tpope/vim-fugitive' },
	{ 'mhinz/vim-signify' },
	-- coding utilities
	{
		'nvim-treesitter/nvim-treesitter',
		branch = "main",
		dependencies = {
			{
				'nvim-treesitter/nvim-treesitter-textobjects',
				branch = "main"
			},
			{
				'nvim-treesitter/nvim-treesitter-context',
				branch = "master",
				opts = { enabled = true, mode = 'topline', line_numbers = true }
			},
		},
		lazy = false,
		build = ':TSUpdate',
		config = function ()
			vim.api.nvim_create_autocmd('FileType', {
				pattern = {
					'go', 'gomod', 'gosum', 'gowork', 'lua', 'yaml', 'toml', 'json',
					'sql', 'proto', 'c', 'python', 'gitignore', 'dockerfile',
					'markdown',
				},
				callback = function()
					-- syntax highlighting, provided by Neovim
					vim.treesitter.start()
					-- indentation, provided by nvim-treesitter
					vim.bo.indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()"
				end,
			})

			local langs = {
				'go', 'gomod', 'gosum', 'gowork', 'lua', 'yaml', 'toml', 'json',
				'sql', 'proto', 'c', 'python', 'gitignore', 'dockerfile',
				'markdown',
			}

			-- replaces ensure_installed (async, skips what's already installed)
			local parsers = vim.list_extend({ 'markdown_inline' }, langs)
			require('nvim-treesitter').install(parsers)
		end
	},
	{ 'tpope/vim-commentary' },
	{
		'preservim/nerdtree',
		cmd = 'NERDTreeToggle',
	},
	{
		'majutsushi/tagbar',
		cmd = 'TagbarToggle',
	},
	--{ 'joe-skb7/cscope-maps' },
	{
		'nvim-telescope/telescope.nvim',
		 dependencies = { 'nvim-lua/plenary.nvim' },
	},
	{ 'nvim-telescope/telescope-fzf-native.nvim' },
	-- debugger integration
	{ 'mfussenegger/nvim-dap' },
	{ 'rcarriga/nvim-dap-ui' },
	{ 'theHamsta/nvim-dap-virtual-text' },
	{ 'stevearc/overseer.nvim' },
	{ 'Civitasv/cmake-tools.nvim' },
	{ 'leoluz/nvim-dap-go' },
	{ 'nvim-neotest/nvim-nio' },
	-- LSP-related 
	{
		'folke/lazydev.nvim',
		ft = "lua",
		opts = {
			library = {
				{ path = "${3rd}/luv/library", words = { "vim%.uv" } },
			},
		},
	},
	{
		'saghen/blink.cmp',
		-- optional: provides snippets for the snippet source
		dependencies = { 'rafamadriz/friendly-snippets' },
		version = '1.*',
		opts = {
			-- 'default' (recommended) for mappings similar to built-in completions (C-y to accept)
			-- 'super-tab' for mappings similar to vscode (tab to accept)
			-- 'enter' for enter to accept
			-- 'none' for no mappings
			keymap = { preset = 'default' },
			appearance = {
				nerd_font_variant = 'mono'
			},
			completion = { documentation = { auto_show = false } },
			fuzzy = { implementation = "prefer_rust_with_warning" }
		},
		opts_extend = { "sources.default" }
	},
	{
		'ziglang/zig.vim',
		init = function ()
			vim.g.zig_fmt_parse_errors = 0
			vim.g.zig_fmt_autosave = 0
		end,
		config = function ()
			vim.api.nvim_create_autocmd('BufWritePre', {
				pattern = { "*.zig", "*.zon" },
				callback = function(ev)
					vim.lsp.buf.format()
				end
			})
		end
	}
}
