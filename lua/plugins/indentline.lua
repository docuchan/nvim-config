return {
  "lukas-reineke/indent-blankline.nvim",
  main = "ibl", -- v3以降はこの指定が必要
  opts = {
    indent = {
      char = "│", -- 表示するインデント文字
    },
    scope = {
      enabled = true,
    },
  },
  event = { "BufReadPre", "BufNewFile" }, -- 遅延ロード設定
}
