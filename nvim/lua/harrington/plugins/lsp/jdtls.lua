return {
	"mfussenegger/nvim-jdtls",
	ft = "java",
	dependencies = { "williamboman/mason.nvim" },
	config = function()
		local function start()
			local jdtls = require("jdtls")
			local mason = vim.fn.stdpath("data") .. "/mason"
			local jdtls_home = mason .. "/packages/jdtls"
			if vim.fn.isdirectory(jdtls_home) == 0 then
				vim.notify("jdtls not installed yet — run :MasonInstall jdtls", vim.log.levels.WARN)
				return
			end

			local root = vim.fs.root(0, { "mvnw", "gradlew", "pom.xml", "build.gradle", "build.gradle.kts", ".git" })
				or vim.fn.getcwd()
			local workspace = vim.fn.stdpath("cache") .. "/jdtls-workspace/" .. vim.fn.fnamemodify(root, ":t")

			local cmd = { mason .. "/bin/jdtls", "-data", workspace }
			local lombok = jdtls_home .. "/lombok.jar"
			if vim.uv.fs_stat(lombok) then
				table.insert(cmd, "--jvm-arg=-javaagent:" .. lombok)
			end

			jdtls.start_or_attach({
				cmd = cmd,
				root_dir = root,
				capabilities = require("cmp_nvim_lsp").default_capabilities(),
				settings = {
					java = {
						signatureHelp = { enabled = true },
						completion = {
							favoriteStaticMembers = {
								"org.junit.jupiter.api.Assertions.*",
								"org.mockito.Mockito.*",
								"org.springframework.test.web.servlet.result.MockMvcResultMatchers.*",
								"org.springframework.test.web.servlet.request.MockMvcRequestBuilders.*",
							},
						},
						sources = { organizeImports = { starThreshold = 9999, staticStarThreshold = 9999 } },
						configuration = { updateBuildConfiguration = "automatic" },
					},
				},
				init_options = { bundles = {} },
			})

			local opts = { buffer = 0, silent = true }
			vim.keymap.set(
				"n",
				"<leader>jo",
				jdtls.organize_imports,
				vim.tbl_extend("force", opts, { desc = "Java organize imports" })
			)
			vim.keymap.set(
				"n",
				"<leader>jv",
				jdtls.extract_variable,
				vim.tbl_extend("force", opts, { desc = "Java extract variable" })
			)
			vim.keymap.set("n", "<leader>jm", function()
				jdtls.extract_method(true)
			end, vim.tbl_extend("force", opts, { desc = "Java extract method" }))
		end

		vim.api.nvim_create_autocmd("FileType", { pattern = "java", callback = start })
		start() -- current buffer (lazy loaded on ft)
	end,
}
