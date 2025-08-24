return {
  {
    "nvim-lualine/lualine.nvim",
    dependencies = { "nvim-tree/nvim-web-devicons" }, -- アイコン表示用
    config = function()
      require("lualine").setup({
        options = {
          theme = "auto", -- Goneovimに合うテーマを自動選択
          icons_enabled = true,
          section_separators = { left = "", right = "" },
          component_separators = { left = "", right = "" },
        },
      })
    end,
  },
}
