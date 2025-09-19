return {
	{
		"tpope/vim-commentary",
		lazy = false, -- load immediately at startup
		priority = 1000, -- high priority if you want it before others (optional)
	},
	{
		"tpope/vim-surround",
		lazy = false, -- load immediately at startup
		priority = 1000, -- high priority if you want it before others (optional)
	},
	{
		"tpope/vim-eunuch",
		lazy = false, -- load immediately at startup
		priority = 1000, -- high priority if you want it before others (optional
	},
	{
		"tpope/vim-sleuth",
		lazy = false, -- load immediately at startup
		priority = 1000, -- high priority if you want it before others (optional)
	},
	{
		"tpope/vim-repeat",
		lazy = false, -- load immediately at startup
		priority = 1000, -- high priority if you want it before others (optional)
	},
	{
		"tpope/vim-unimpaired",
		lazy = false, -- load immediately at startup
		priority = 1000, -- high priority if you want it before others (optional)
	},
	{
		"windwp/nvim-autopairs",
		lazy = false, -- load immediately at startup
		priority = 1000,
		event = "InsertEnter",
		config = true,
	},
	{
		"stevearc/conform.nvim",
		event = { "BufWritePre" },
		cmd = { "ConformInfo" },
		keys = {
			{
				"<leader>fo",
				function()
					require("conform").format({ async = true })
				end,
				mode = "",
				desc = "Format buffer",
			},
		},
		opts = {
			formatters_by_ft = {
				lua = { "stylua" },
				python = { "isort", "black" },
				javascript = { "prettierd", "prettier", stop_after_first = true },
				javascript = { "prettier" },
				typescript = { "prettier" },
				javascriptreact = { "prettier" },
				typescriptreact = { "prettier" },
				json = { "prettier" },
				css = { "prettier" },
				html = { "prettier" },
				php = { "php_cs_fixer" },
			},
			default_format_opts = {
				lsp_format = "fallback",
			},
			format_on_save = { timeout_ms = 500 },
			formatters = {
				shfmt = {
					prepend_args = { "-i", "2" },
				},
			},
		},
		init = function()
			vim.o.formatexpr = "v:lua.require'conform'.formatexpr()"
		end,
	},
	{
		"nvim-lualine/lualine.nvim",
		dependencies = { "nvim-tree/nvim-web-devicons" },
		config = function()
			require("lualine").setup({
				options = { theme = "horizon" },
			})
		end,
	},

	{
		"akinsho/bufferline.nvim",
		version = "*",
		dependencies = "nvim-tree/nvim-web-devicons",
		config = function()
			require("bufferline").setup({
				options = {
					offsets = {
						{
							filetype = "NvimTree",
							text = "File Explorer",
							highlight = "StatusLine",
							text_align = "left",
						},
					},
				},
			})
		end,
	},
	{
		"kdheepak/lazygit.nvim",
		lazy = true,
		cmd = {
			"LazyGit",
			"LazyGitConfig",
			"LazyGitCurrentFile",
			"LazyGitFilter",
			"LazyGitFilterCurrentFile",
		},
		-- optional for floating window border decoration
		dependencies = {
			"nvim-lua/plenary.nvim",
		},
		-- setting the keybinding for LazyGit with 'keys' is recommended in
		-- order to load the plugin when the command is run for the first time
		keys = {
			{ "<leader>lg", "<cmd>LazyGit<cr>", desc = "LazyGit" },
		},
	},
	{
		"voldikss/vim-floaterm",
		config = function()
			vim.keymap.set("n", "<F1>", ":FloatermToggle<CR>")
			vim.keymap.set("t", "<F1>", "<C-\\><C-n>:FloatermToggle<CR>")
		end,
	},
	{
		"nvim-treesitter/nvim-treesitter",
		config = function()
			require("nvim-treesitter.configs").setup({
				ensure_installed = {
					"php",
					"phpdoc",
					"javascript",
					"typescript",
					"tsx",
					"html",
					"css",
					"lua",
					"json",
				},
				highlight = {
					enable = true,
				},
			})
		end,
	},
	{
		"folke/tokyonight.nvim",
		lazy = false, -- load immediately
		priority = 1000, -- load before everything else
		opts = {
			style = "moon",
		},
		config = function(_, opts)
			require("tokyonight").setup(opts)
			vim.cmd.colorscheme("tokyonight")
		end,
	},

	{
		"kevinhwang91/nvim-ufo",
		dependencies = {
			{ "kevinhwang91/promise-async" },
		},
	},
	{
		"lukas-reineke/indent-blankline.nvim",
		main = "ibl",
		---@module "ibl"
		---@type ibl.config
		opts = {},
		{
			"neovim/nvim-lspconfig",
			dependencies = {
				"williamboman/mason.nvim",
				"williamboman/mason-lspconfig.nvim",
			},
			config = function()
				require("mason").setup()

				require("mason-lspconfig").setup({
					ensure_installed = {
						"intelephense",
						"tailwindcss",
						"eslint",
						"ts_ls",
					},
				})

				-- Use the new API
				local lspconfig = vim.lsp.config

				lspconfig("intelephense", {})

				lspconfig("tailwindcss", {})

				lspconfig("eslint", {
					cmd = { "yarn", "eslint", "--stdin", "--stdin-filename", "%filepath" },
				})

				lspconfig("ts_ls", {})
			end,
		},
	},
	{
		"nvim-neo-tree/neo-tree.nvim",
		branch = "v3.x",
		dependencies = {
			"nvim-lua/plenary.nvim",
			"MunifTanjim/nui.nvim",
			"nvim-tree/nvim-web-devicons", -- optional, but recommended
		},
		lazy = false,
		keys = {
			{ "<leader>fe", "<cmd>Neotree toggle<CR>", desc = "Toggle Neo-tree Explorer" },
		},
	},
	{
		"nvim-telescope/telescope.nvim",
		tag = "0.1.8", -- latest stable (or branch = "0.1.x")
		dependencies = { "nvim-lua/plenary.nvim" },
		keys = {
			{ "<leader>ff", "<cmd>Telescope find_files<cr>", desc = "Find Files" },
			{ "<leader>fg", "<cmd>Telescope live_grep<cr>", desc = "Live Grep" },
		},
	},
}
