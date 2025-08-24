-- ファイラー neo-tree の設定
return {
  {
    "nvim-neo-tree/neo-tree.nvim",
    branch = "v3.x",
    dependencies = {
      "nvim-lua/plenary.nvim",
      "nvim-tree/nvim-web-devicons",
      "MunifTanjim/nui.nvim",
    },
    config = function()
      require("neo-tree").setup({
        filesystem = {
          window = {
            width = 30,
          },
          filtered_items = {
            visible = true, -- 隠しファイルの表示
            hide_dotfiles = false, -- ドットファイルを非表示にしない
          },
          bind_to_cwd = true, -- Neovimのcwdに連動
        },
      })
    end,
  },
}
