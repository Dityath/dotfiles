return {
  -- PHP LSP
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        phpactor = {},
        -- or use intelephense (paid but better)
        -- intelephense = {},
      },
    },
  },

  -- PHP specific tools
  {
    "gbprod/phpactor.nvim",
    build = function()
      require("phpactor.handler.update")()
    end,
    dependencies = {
      "nvim-lua/plenary.nvim",
      "neovim/nvim-lspconfig",
    },
    opts = {},
  },
}
