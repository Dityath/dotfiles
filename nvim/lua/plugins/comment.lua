return {
  "numToStr/Comment.nvim",
  config = function()
    require("Comment").setup()

    -- Comment toggle with <leader>/
    vim.keymap.set("n", "<leader>/", function()
      require("Comment.api").toggle.linewise.current()
    end, { desc = "Toggle comment line" })

    vim.keymap.set(
      "v",
      "<leader>/",
      "<ESC><cmd>lua require('Comment.api').toggle.linewise(vim.fn.visualmode())<CR>",
      { desc = "Toggle comment selection" }
    )
  end,
}
