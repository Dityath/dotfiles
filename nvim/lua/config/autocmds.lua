local function augroup(name)
  return vim.api.nvim_create_augroup("lazyvim_" .. name, { clear = true })
end

vim.api.nvim_create_autocmd("ColorScheme", {
  group = augroup("transparency"),
  callback = function()
    local groups = {
      "Normal",
      "NormalFloat",
      "FloatBorder",
      "Pmenu",
      "Terminal",
      "EndOfBuffer",
      "FoldColumn",
      "Folded",
      "SignColumn",
      -- Neo-tree specific
      "NeoTreeNormal",
      "NeoTreeNormalNC",
      "NeoTreeEndOfBuffer",
      "NeoTreeWinSeparator",
    }

    for _, group in ipairs(groups) do
      vim.cmd.highlight(group .. " guibg=NONE ctermbg=NONE")
    end
  end,
})
