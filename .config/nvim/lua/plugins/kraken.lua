-- kraken-core checkouts live in many places (worktrees), so match a file that
-- only kraken-core tracks instead of a directory name.
local function in_kraken_core()
  return vim.fs.root(vim.uv.cwd(), ".high_water_mark_commit.txt") ~= nil
end

return {
  {
    "octoenergy/kraken.nvim",
    cond = in_kraken_core,
    cmd = {
      "KLocateTests",
      "KAddTestFile",
      "KRunTestFile",
      "KCreateSlackPrLink",
      "KSwitchPostgresInstance",
      "KOpenCommitPRLink",
    },
    opts = {},
  },
}
