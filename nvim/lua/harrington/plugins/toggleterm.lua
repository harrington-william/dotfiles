return {
	"akinsho/toggleterm.nvim",
	version = "*",
	config = function()
		require("toggleterm").setup({
			direction = "vertical",
			size = function(term)
				if term.direction == "vertical" then
					return vim.o.columns * 0.5
				end
			end,
			open_mapping = [[<C-`>]],
			shell = vim.o.shell,
		})
	end,
}
