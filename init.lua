local M = {}

M.setup = function(opts)
  opts = opts or {}

  local row, col

  vim.api.nvim_create_autocmd("InsertCharPre", {
    pattern = "*",
    callback = function()
      local char = vim.v.char
      if char:match("%w") and vim.fn.pumvisible() == 0 then
        row = vim.fn.line(".")
        col = vim.fn.col(".")
        vim.schedule(function()
          if vim.fn.mode() ~= "i" then return end
          if vim.fn.line(".") ~= row or vim.fn.col(".") ~= col + 1 then return end
          if vim.fn.pumvisible() == 0 then
            vim.api.nvim_feedkeys(
              vim.api.nvim_replace_termcodes("<C-n>", true, false, true), "n", false
            )
          end
        end)
      end
    end,
  })

  vim.api.nvim_set_keymap("i", "<CR>",
    'pumvisible() ? "<C-y>" : "<CR>"', { expr = true, noremap = true })
  vim.api.nvim_set_keymap("i", "<Esc>",
    'pumvisible() ? "<C-y><Esc>" : "<Esc>"', { expr = true, noremap = true })
end

return M
