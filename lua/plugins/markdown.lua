return {
  {
    "iamcco/markdown-preview.nvim",
    ft = { "markdown" },
    build = function()
      vim.fn["mkdp#util#install"]()
    end,
    config = function()
      vim.g.mkdp_auto_start = 0
      vim.g.mkdp_auto_close = 1
      vim.g.mkdp_refresh_slow = 0
      vim.g.mkdp_command_for_global = 1
      vim.g.mkdp_open_to_the_world = 0
      vim.g.mkdp_browser = "start" -- 既定のブラウザを使う
    end,
  },

  {
    "jakewvincent/mkdnflow.nvim",
    ft = { "markdown" },
    config = function()
      require("mkdnflow").setup({
        modules = {
          maps = true,
          links = true,
          TOC = true,
          tables = false,
          yaml = false,
        },
        filetypes = { md = true, markdown = true },
        create_dirs = true,
        perspective = {
          priority = "current",
          fallback = "last",
          root_tell = false,
          root = ".", -- プロジェクトルートを自動で使う
        },
        links = {
          style = "wiki", -- [[リンク]] 形式
          name_is_source = true,
          conceal = true,
          context = 0,
          implicit_extension = nil,
          transform_implicit = false,
          transform_explicit = function(text)
            return text:gsub(" ", "-")
          end,
        },
        mappings = {
          MkdnEnter = { "n", "<CR>" },
          MkdnTab = { "n", "<Tab>" },
          MkdnShifttab = { "n", "<S-Tab>" },
          MkdnNextLink = { "n", "<Leader>mn" },
          MkdnPrevLink = { "n", "<Leader>mp" },
          MkdnCreateLink = { "n", "<leader>ml" },
          MkdnCreateLinkFromSelection = { "v", "<leader>ml" },
        },
      })
    end,
  },
  {
    "MeanderingProgrammer/render-markdown.nvim",
    dependencies = {
      "nvim-treesitter/nvim-treesitter",
      "nvim-tree/nvim-web-devicons", -- 任意
    },
    ft = { "markdown" },
    keys = {
      { "<Space>sm", ":RenderMarkdown toggle<CR>" },
    },
    opts = {},
  },
}
