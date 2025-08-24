-- lua/settings/keymap.lua
-- Leader キーの設定
vim.g.mapleader = " "
vim.g.maplocalleader = ","

-- neo-tree 起動 <C-n>
vim.keymap.set("n", "<C-n>", "<cmd>Neotree filesystem reveal left<CR>")

-- Telescope よく使う検索マッピング
vim.keymap.set("n", "<leader>ff", "<cmd>Telescope find_files<CR>", { desc = "ファイル検索" })
vim.keymap.set("n", "<leader>fg", "<cmd>Telescope live_grep<CR>", { desc = "全文検索" })
vim.keymap.set("n", "<leader>fb", "<cmd>Telescope buffers<CR>", { desc = "バッファ一覧" })
vim.keymap.set("n", "<leader>fh", "<cmd>Telescope help_tags<CR>", { desc = "ヘルプ検索" })
vim.keymap.set(
  "n",
  "<leader>fp",
  "<cmd>Telescope projects<CR>",
  { desc = "プロジェクト一覧ジャンプ" }
)
vim.keymap.set("n", "<leader>z", "<cmd>Telescope zoxide list<CR>", { desc = "Zoxide jump" })
