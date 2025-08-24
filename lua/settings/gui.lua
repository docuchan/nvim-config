-- Goneovim 用設定
if vim.fn.exists("g:goneovim") == 1 then
  -- フォント設定（Goneovim用）
  pcall(function()
    vim.opt.guifont = "Hack Nerd Font:h12"
    vim.opt.guifontwide = "MeiryoKe_Console:h12"
  end)
  -- IME 操作性強化
  vim.g.goneovim_input_method_enabled = true

  vim.g.goneovim_input_method_imselect = "auto" -- Windowsでは通常'auto'
end
