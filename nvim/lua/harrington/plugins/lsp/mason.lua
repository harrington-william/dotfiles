return {
	{
		"williamboman/mason-lspconfig.nvim",
		opts = {
			handlers = {
				-- default handler: runs for every server Mason installs
				function(server_name)
					require("lspconfig")[server_name].setup({
						capabilities = require("cmp_nvim_lsp").default_capabilities(),
					})
				end,

				-- jdtls is managed by nvim-jdtls (plugins/lsp/jdtls.lua)
				["jdtls"] = function() end,

				["svelte"] = function()
					require("lspconfig").svelte.setup({
						capabilities = require("cmp_nvim_lsp").default_capabilities(),

						on_attach = function(client)
							vim.api.nvim_create_autocmd("BufWritePost", {
								pattern = { "*.js", "*.ts" },
								callback = function(ctx)
									client:notify("$/onDidChangeTsOrJsFile", { uri = ctx.match })
								end,
							})
						end,
					})
				end,
			},
			ensure_installed = {
				"ts_ls",
				"html",
				"cssls",
				"tailwindcss",
				"svelte",
				"lua_ls",
				"graphql",
				"emmet_ls",
				"prismals",
				"pyright",
				"eslint",
				"clangd",
				"gopls",
				"jdtls",
			},
		},
		dependencies = {
			{
				"williamboman/mason.nvim",
				opts = {
					ui = {
						icons = {
							package_installed = "✓",
							package_pending = "➜",
							package_uninstalled = "✗",
						},
					},
				},
			},
			"neovim/nvim-lspconfig",
		},
	},
	{
		"WhoIsSethDaniel/mason-tool-installer.nvim",
		opts = {
			ensure_installed = {
				"prettier",
				"stylua",
				"isort",
				"black",
				"pylint",
				"eslint_d",
				"rust-analyzer",
			},
		},
		dependencies = {
			"williamboman/mason.nvim",
		},
	},
}
