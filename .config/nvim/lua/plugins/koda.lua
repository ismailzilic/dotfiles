return {
	"oskarnurm/koda.nvim",
	lazy = false,
	priority = 1000,
	config = function()
		require("koda").setup({
			transparent = false,
			colors = {
				bg = "#000000",
			},
		})

		vim.cmd("colorscheme koda-dark")
	end,
}
