-- lua/plugins/telescope.lua
return {
  {
    "nvim-telescope/telescope.nvim",
    tag = "0.1.8", -- 安定版を指定
    dependencies = {
      "nvim-lua/plenary.nvim",
      "jvgrootveld/telescope-zoxide",
    },
    config = function()
      local telescope = require("telescope")
      telescope.setup({
        defaults = {
          layout_config = { width = 0.75 },
          file_ignore_patterns = { "%.git/", "node_modules", "vendor" },
        },
        pickers = {
          find_files = { hidden = true },
        },
        extensions = {
          zoxide = {
            mappings = {
              default = {
                action = function(selection)
                  if not selection then
                    vim.notify("No selection received", vim.log.levels.WARN)
                    return
                  end
                  vim.cmd("cd " .. selection.path)
                end,
              },
            },
          },
        },
      })
      telescope.load_extension("zoxide")

      -- 🔹 project.nvim の拡張を読み込む
      telescope.load_extension("projects")
    end,
  },
}
