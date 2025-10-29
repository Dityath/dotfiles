return {
  { "folke/tokyonight.nvim", enabled = false },

  {
    "catppuccin/nvim",
    name = "catppuccin",
    priority = 1000,
    opts = {
      flavour = "macchiato", -- latte, frappe, macchiato, mocha
      background = { -- :h background
        light = "latte",
        dark = "macchiato",
      },
      transparent_background = true, -- disables setting the background color
      show_end_of_buffer = false, -- shows the '~' characters after the end of buffers
      term_colors = true, -- sets terminal colors (e.g. `g:terminal_color_0`)
      dim_inactive = {
        enabled = false, -- dims the background color of inactive window
        shade = "dark",
        percentage = 0.15, -- percentage of the shade to apply to the inactive window
      },
      no_italic = false, -- Force no italic
      no_bold = false, -- Force no bold
      no_underline = false, -- Force no underline
      styles = { -- Handles the styles of general hi groups (see `:h highlight-args`):
        comments = { "italic" }, -- Change the style of comments
        conditionals = { "italic" },
        loops = {},
        functions = {},
        keywords = {},
        strings = {},
        variables = {},
        numbers = {},
        booleans = {},
        properties = {},
        types = {},
        operators = {},
      },
      color_overrides = {
        -- Subtle Claude accent colors
        peach = "#C15F3C",    -- Crail (Claude's signature orange)
        maroon = "#C15F3C",   -- Crail for secondary accent
        blue = "#C15F3C",     -- Crail for primary accent
      },
      custom_highlights = function(colors)
        return {
          -- Force Neo-tree transparency with all possible highlight groups
          NeoTreeNormal = { bg = colors.none },
          NeoTreeNormalNC = { bg = colors.none },
          NeoTreeEndOfBuffer = { bg = colors.none },
          NeoTreeWinSeparator = { bg = colors.none },
          NeoTreeVertSplit = { bg = colors.none },
          NeoTreeStatusLine = { bg = colors.none },
          NeoTreeStatusLineNC = { bg = colors.none },
          NeoTreeCursorLine = { bg = colors.none },
          NeoTreeFloatBorder = { bg = colors.none },
          NeoTreeFloatTitle = { bg = colors.none },
          -- Also try these generic ones that might be used
          NeoTreeTabInactive = { bg = colors.none },
          NeoTreeTabActive = { bg = colors.none },
          NeoTreeTabSeparatorInactive = { bg = colors.none },
          NeoTreeTabSeparatorActive = { bg = colors.none },
        }
      end,
      integrations = {
        cmp = true,
        gitsigns = true,
        neotree = true,
        treesitter = true,
        mini = {
          enabled = true,
          indentscope_color = "",
        },
        alpha = true,
        dashboard = true,
        flash = true,
        hop = true,
        leap = true,
        lsp_trouble = true,
        mason = true,
        neotest = true,
        noice = true,
        notify = true,
        nvimtree = true,
        semantic_tokens = true,
        telescope = true,
        treesitter_context = true,
        which_key = true,
      },
    },
  },

  {
    "LazyVim/LazyVim",
    opts = {
      colorscheme = "catppuccin",
    },
  },
}
