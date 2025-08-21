return {
  {
    "neovim/nvim-lspconfig",
    opts = {
      servers = {
        tsserver = {},
        tailwindcss = {},
        eslint = {},
      },
    },
  },

  -- Enhanced TypeScript experience
  {
    "pmizio/typescript-tools.nvim",
    dependencies = { "nvim-lua/plenary.nvim", "neovim/nvim-lspconfig" },
    opts = {},
  },

  -- React snippets and utilities
  {
    "windwp/nvim-ts-autotag",
    opts = {},
  },
}
