-- AstroLSP allows you to customize the features in AstroNvim's LSP configuration engine
-- Configuration documentation can be found with `:h astrolsp`
-- NOTE: We highly recommend setting up the Lua Language Server (`:LspInstall lua_ls`)
--       as this provides autocomplete and documentation while editing

---@type LazySpec
return {
  "AstroNvim/astrolsp",
  ---@type AstroLSPOpts
  opts = {
    config = {
      rust_analyzer = {
        settings = {
          ["rust-analyzer"] = {
            lens = { enable = false },
            hover = { actions = { enable = false } },
          },
        },
      },
    },
    handlers = {
      stylua = false,
    },
    formatting = {
      filter = function(client)
        local bufnr = vim.api.nvim_get_current_buf()
        if client.name == "gopls" and vim.bo[bufnr].filetype == "go" then return false end
        for _, c in ipairs(vim.lsp.get_clients { bufnr = bufnr }) do
          if c.name == "oxfmt" then return client.name == "oxfmt" end
        end
        return true
      end,
    },
  },
}
