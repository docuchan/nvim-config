-- lua/plugins/project.lua
return {
  {
    "ahmedkhalf/project.nvim",
    lazy = false, -- 起動時に読み込む（cwd の自動変更を確実にするため）
    config = function()
      require("project_nvim").setup({
        manual_mode = true, -- 自動 cd を無効化
        detection_methods = { "lsp", "pattern" }, -- 動作確認のためコメントアウト
        patterns = { ".git", "Cargo.toml", "package.json", "Makefile" },
        silent_chdir = true, -- cwd 変更時にメッセージを出さない
      })
    end,
  },
}
