-- Go language configuration, aligned with the VSCode "Go" profile.
-- Filetype-local editor options live in after/ftplugin/go.lua and gosum.lua.

---@type LazySpec
return {
  {
    "AstroNvim/astrolsp",
    opts = function(_, opts)
      opts.config = opts.config or {}

      -- Match the VSCode Go profile's gopls settings. Replacing the table removes
      -- AstroCommunity defaults such as `buildFlags = { "-tags", "integration" }`.
      opts.config.gopls = {
        cmd = { vim.fn.expand "~/go/bin/gopls" },
        settings = {
          gopls = {
            semanticTokens = true,
            codelenses = {
              generate = true,
              regenerate_cgo = true,
              test = true,
              tidy = true,
              upgrade_dependency = true,
              vendor = true,
              vulncheck = true,
            },
            hints = {
              assignVariableTypes = false,
              compositeLiteralFields = false,
              compositeLiteralTypes = false,
              constantValues = false,
              functionTypeParameters = false,
              parameterNames = false,
              rangeVariableTypes = false,
            },
          },
        },
      }

      -- Match `go.lintTool = "golangci-lint-v2"` and `go.lintFlags`.
      opts.config.golangci_lint_ls = {
        init_options = {
          command = {
            vim.fn.expand "~/go/bin/golangci-lint-v2",
            "run",
            "--output.json.path",
            "stdout",
            "--show-stats=false",
            "--issues-exit-code=1",
            "--path-mode=abs",
            "--fast-only",
          },
        },
      }

      return opts
    end,
  },
  {
    "nvimtools/none-ls.nvim",
    opts = function(_, opts)
      local null_ls = require "null-ls"

      opts.sources = require("astrocore").list_insert_unique(opts.sources, {
        -- Match VSCode: go.formatTool = custom, customFormatter = golangci-lint-v2
        null_ls.builtins.formatting.gofmt.with {
          name = "golangci_lint_fmt",
          generator_opts = {
            command = vim.fn.expand "~/go/bin/golangci-lint-v2",
            args = { "fmt", "--stdin" },
            to_stdin = true,
          },
        },
      })
    end,
  },
  {
    "jay-babu/mason-null-ls.nvim",
    optional = true,
    opts = {
      handlers = {
        -- Go formatting now uses golangci-lint-v2, not goimports.
        goimports = function() end,
      },
    },
  },
}
