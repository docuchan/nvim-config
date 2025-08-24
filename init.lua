-- 基本設定
pcall(require, "settings.options")
-- キー設定の読み込み
pcall(require, "settings.keymaps")
-- gui 固有設定読み込み
pcall(require, "settings.gui")
-- ファイルタイプ別設定
pcall(require, "settings.autocmds")

-- プラグイン管理 (lazy.nvim) の設定
local lazypath = vim.fn.stdpath("data") .. "/lazy/lazy.nvim"
lazypath = lazypath:gsub("\\", "/")
if not vim.loop.fs_stat(lazypath) then
  vim.fn.system({
    "git",
    "clone",
    "--filter=blob:none",
    "https://github.com/folke/lazy.nvim.git",
    "--branch=stable",
    lazypath,
  })
end
vim.opt.rtp:prepend(lazypath)

require("lazy").setup({
  spec = {
    { import = "plugins" },
  },
  rocks = {
    enabled = false, -- LuaRocks サポートを完全に無効化
  },
})
