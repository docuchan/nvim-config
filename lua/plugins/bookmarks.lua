-- lua/plugins/bookmarks.lua
return {
  "crusj/bookmarks.nvim",
  branch = "main",
  dependencies = { "nvim-web-devicons" },
  config = function()
    require("bookmarks").setup({
      -- オプション例（必要に応じてカスタマイズ）
      signs = {
        bookmark = "", -- Nerd Font 推奨
        annotate = "📝",
      },
      mappings_enabled = true,
    })
    require("telescope").load_extension("bookmarks")
  end,
}
