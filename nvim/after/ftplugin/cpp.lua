vim.schedule(function()
  -- 1. Nuke Tree-sitter indent
  vim.bo.indentexpr = ""

  -- 2. Layout parameters
  vim.bo.shiftwidth = 4
  vim.bo.tabstop = 4
  vim.bo.softtabstop = 4

  -- 3. Native cindent with your desired rules
  vim.bo.cindent = true
  vim.bo.smartindent = false
  vim.bo.autoindent = true
  vim.bo.cinoptions = "g0,h1s,N-s"

  -- 4. Banish the std:: and ternary snap forever by removing colon from cinkeys
  vim.opt_local.cinkeys:remove(":")
end)

-- 5. Automatically snap access specifiers to column 1 when typed or completed
vim.api.nvim_create_autocmd("TextChangedI", {
  pattern = { "*.cpp", "*.hpp", "*.h", "*.cc", "*.c" },
  callback = function()
    -- Guard: If blink.cmp completion menu is visible (scrolling/previewing), exit immediately
    local ok, blink = pcall(require, "blink.cmp")
    if ok and blink.is_visible and blink.is_visible() then
      return
    end

    local line = vim.api.nvim_get_current_line()
    -- Match lines that are strictly access specifiers
    if line:match("^%s*public%s*:$") or line:match("^%s*private%s*:$") or line:match("^%s*protected%s*:$") then
      -- If already at column 1 (no leading whitespace), do nothing
      if line:match("^%S") then
        return
      end

      local cursor = vim.api.nvim_win_get_cursor(0)
      local line_num = cursor[1]

      -- Strip leading whitespace cleanly without normal-mode side effects
      local trimmed = line:match("^%s*(.*)$")
      vim.api.nvim_buf_set_lines(0, line_num - 1, line_num, false, { trimmed })

      -- Adjust cursor column to account for the removed indentation
      local col_diff = #line - #trimmed
      if cursor[2] >= col_diff then
        pcall(vim.api.nvim_win_set_cursor, 0, { line_num, cursor[2] - col_diff })
      end
    end
  end,
})
