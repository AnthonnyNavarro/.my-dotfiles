return {
  "aidyak/tokusa",
  init = function()
    vim.api.nvim_create_autocmd("ColorScheme", {
      callback = function()
        if vim.g.colors_name ~= "tokusa" then
          return
        end
        local border = {
          "NoiceCmdlinePopupBorder",
          "SnacksNotifierBorderInfo",
        }
        local title = {
          "NoiceCmdlineIcon",
          "SnacksNotifierTitleInfo",
          "SnacksNotifierIconInfo",
        }
        local bold_title = {
          "NoiceCmdlinePopupTitle",
          "NoiceCmdlinePopupTitleCmdline",
          "NoiceCmdlinePopupTitleSearch",
          "NoiceCmdlinePopupTitleFilter",
          "NoiceCmdlinePopupTitleLua",
          "NoiceCmdlinePopupTitleHelp",
        }
        for _, g in ipairs(border) do
          vim.api.nvim_set_hl(0, g, { fg = "#334a37" })
        end
        for _, g in ipairs(title) do
          vim.api.nvim_set_hl(0, g, { fg = "#d7ffd7" })
        end
        for _, g in ipairs(bold_title) do
          vim.api.nvim_set_hl(0, g, { fg = "#d7ffd7", bold = true })
        end

        -- need to see if i ever want to change the color of parentheses, brackets, etc.

        -- vim.api.nvim_set_hl(0, "LspInLayHint", { fg = "#5f7f62", italic = false })
      end,
    })
  end,
}
