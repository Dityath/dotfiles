-- ~/.config/nvim/lua/plugins/neo-tree-transparency.lua
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = function(_, opts)
    -- Force transparent background for Neo-tree
    return opts
  end,
  config = function(_, opts)
    require("neo-tree").setup(opts)

    -- Force transparency after Neo-tree loads
    vim.api.nvim_create_autocmd("FileType", {
      pattern = "neo-tree",
      callback = function()
        vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "NeoTreeEndOfBuffer", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "NeoTreeWinSeparator", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "NeoTreeVertSplit", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "NeoTreeStatusLine", { bg = "NONE" })
        vim.api.nvim_set_hl(0, "NeoTreeStatusLineNC", { bg = "NONE" })
      end,
    })

    -- Also set it immediately after colorscheme loads
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = function()
        vim.defer_fn(function()
          vim.api.nvim_set_hl(0, "NeoTreeNormal", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "NeoTreeNormalNC", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "NeoTreeEndOfBuffer", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "NeoTreeWinSeparator", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "NeoTreeVertSplit", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "NeoTreeStatusLine", { bg = "NONE" })
          vim.api.nvim_set_hl(0, "NeoTreeStatusLineNC", { bg = "NONE" })
        end, 100)
      end,
    })
  end,
}
