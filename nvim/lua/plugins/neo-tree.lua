-- ~/.config/nvim/lua/plugins/neo-tree.lua
return {
  "nvim-neo-tree/neo-tree.nvim",
  opts = {
    window = {
      -- Make the Neo-tree window transparent
      -- This works in conjunction with the highlight groups
      width = 20,
      mappings = {
        -- Your custom Neo-tree mappings here if needed
      },
    },
    filesystem = {
      -- Other filesystem options
      filtered_items = {
        visible = false, -- when true, they will just be displayed differently than normal items
        hide_dotfiles = false,
        hide_gitignored = true,
        hide_by_name = {
          -- "node_modules"
        },
        hide_by_pattern = { -- uses glob style patterns
          -- "*.meta",
          -- "*/src/*/tsconfig.json",
        },
        always_show = { -- remains visible even if other settings would normally hide it
          -- ".gitignored",
        },
        never_show = { -- remains hidden even if visible is toggled to true, this overrides always_show
          -- ".DS_Store",
          -- "thumbs.db"
        },
        never_show_by_pattern = { -- uses glob style patterns
          -- ".null-ls_*",
        },
      },
    },
  },
}
