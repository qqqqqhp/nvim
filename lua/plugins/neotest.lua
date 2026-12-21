-- Vitest test runner via neotest, aligned with the VSCode Vitest Explorer.
---@type LazySpec
return {
  {
    "nvim-neotest/neotest",
    dependencies = {
      "marilari88/neotest-vitest",
    },
    opts = function(_, opts)
      if not opts.adapters then opts.adapters = {} end
      table.insert(opts.adapters, require "neotest-vitest")
    end,
  },
}
