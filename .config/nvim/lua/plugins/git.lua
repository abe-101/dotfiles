-- Opens the GitHub PR that last changed the line under the cursor.
local function open_pr_for_line()
	local file = vim.fn.expand("%:p")
	local dir = vim.fn.fnamemodify(file, ":h")
	local line = vim.fn.line(".")

	local blame = vim.system(
		{ "git", "blame", "-L", line .. "," .. line, "--porcelain", file },
		{ cwd = dir, text = true }
	):wait()
	local commit = (blame.stdout or ""):match("^(%x+)")
	if not commit or commit:match("^0+$") then
		vim.notify("No commit found for this line", vim.log.levels.WARN)
		return
	end

	local pr = vim.system(
		{ "gh", "pr", "list", "--search", commit, "--state", "merged", "--json", "number", "--jq", ".[0].number" },
		{ cwd = dir, text = true }
	):wait()
	local number = vim.trim(pr.stdout or "")
	-- Without a number, `gh pr view` would silently open the current branch's PR instead.
	if number == "" then
		vim.notify("No merged PR found for " .. commit:sub(1, 8), vim.log.levels.WARN)
		return
	end

	vim.system({ "gh", "pr", "view", number, "--web" }, { cwd = dir })
end

return {
	{
		"lewis6991/gitsigns.nvim",
		keys = {
			{ "<leader>gsd", "<cmd>Gitsigns diffthis master<cr>" },
			{ "<leader>ghP", open_pr_for_line, desc = "Open PR that introduced line" },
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
