return {
	{
		"lewis6991/gitsigns.nvim",
		keys = {
			{ "<leader>gsd", "<cmd>Gitsigns diffthis master<cr>" },
		},
		opts = {
			current_line_blame = true,
		},
	},
	{
		"tpope/vim-fugitive",
		keys = {
			{ "<leader>dif", "<cmd>Git difftool<cr>" },
		},
	},
}
