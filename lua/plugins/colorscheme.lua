-- color scheme tokyonight 設定
return {
  {
    "folke/tokyonight.nvim",
    lazy = false, -- 起動時にすぐ読み込む
    priority = 1000, -- 他のテーマより先に読み込む
    config = function()
      require("tokyonight").setup({
        style = "moon", -- 他に "storm", "night", "day" も選べます
        transparent = true, -- 背景透過を有効にするなら true
        styles = {
          sidebars = "transparent",
          floats = "transparent",
        },
      })
      vim.cmd("colorscheme tokyonight") -- 明示的に適用
    end,
  },
}
