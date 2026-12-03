return {
  {
    "nvim-neotest/neotest",
    opts = {
      output = { open_on_run = true },
      -- Discovery scans the whole repo, which is too slow in large projects.
      discovery = {
        enabled = false,
        concurrent = 1,
      },
      summary = {
        animated = false,
      },
      adapters = {
        ["neotest-python"] = {
          dap = { justMyCode = true, django = true },
          args = { "-vv" },
        },
      },
    },
  },
}
