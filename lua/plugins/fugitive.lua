-- lua/plugins/fugitive.lua
return {
  "tpope/vim-fugitive",
  cmd = { "Git", "Gdiffsplit", "Gread", "Gwrite" },

  keys = {
    { "<leader>gs", "<cmd>Git<CR>", desc = "Git status (Fugitive)" },
    { "<leader>gb", "<cmd>Git blame<CR>", desc = "Git blame" },
    { "<leader>gl", "<cmd>Git log<CR>", desc = "Git log" },
  },
}
