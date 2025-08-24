# Neovim Config 

## 概要
このリポジトリは個人の開発環境の再現・共有を目的としています
Neovim 環境の設計・運用思想に基づき、再現性と納得感を重視して構築された設定群です。

## 設計思想

この環境は、CLI 的操作感と GUI 的フィードバックの融合を目指し、Neovim を中心に設計されています。設定は責務ごとに分割し、設計ログや履歴は Markdown によって資産化しています。

## 特徴
- lazy.nvim による動的プラグイン管理
- Lua によるモジュール分割と責務明確化
- IME制御やGUI/CLIの役割分担を意識した環境構築

## 前提環境
- OS: Windows 11
- シェル: PowerShell 7
- Neovim: v0.9+
- プラグインマネージャ: lazy.nvim

## セットアップ手順
```bash
git clone ...
nvim +Lazy sync
```

## ディレクトリ構成
C:\USERS\YOSHI\APPDATA\LOCAL\NVIM
|   .gitignore
|   .stylua.toml
|   init.lua
|   lazy-lock.json
|   README.md
|   
+---docs
|   |   design-log.md
|   |   
|   +---meta
|   |       design-log-policy.md
|   |       
|   \---template
|           designe-log-entry.md
|           
\---lua
    +---plugins
    |       bookmarks.lua
    |       cmp.lua
    |       colorscheme.lua
    |       conform.lua
    |       fugitive.lua
    |       indentline.lua
    |       lsp.lua
    |       lualine.lua
    |       markdown.lua
    |       neo-tree.lua
    |       prettier.lua
    |       project.lua
    |       rust.lua
    |       telescope.lua
    |       treesitter.lua
    |       
    \---settings
            autocmds.lua
            gui.lua
            keymaps.lua
            options.lua

