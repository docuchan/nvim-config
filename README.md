# Neovim Config 

## 概要
このリポジトリは個人の開発環境の再現・共有を目的としています
Neovim 環境の設計・運用思想に基づき、再現性と納得感を重視して構築された設定群です。

## 設計思想

この環境は、CLI 的操作感と GUI 的フィードバックの融合を目指し、Neovim を中心に設計されています。設定は責務ごとに分割し、設計ログや履歴は Markdown によって資産化しています。

## Neovim 選択の背景

このプロジェクトは、Neovim を中心とした開発環境の設計・運用を通じて、**思考の表現体としてのエディタ環境**を構築する試みです。

1993年に BSD 系 UNIX の `vi` を使い始めて以来、vi 系エディタとの親和性を軸に環境を選択してきました。メール処理の必要性から一時的に Emacs を使った時期もありましたが、環境制約や思想的な違和感から `vi` に回帰。その後、`nvi` や `vim` を経て、現代的な拡張性と Lua による柔軟な設計が可能な `neovim` に辿り着きました。

再びプログラミング学習を始めた今、納得感のある環境構築を目指して `neovim` を選択し、設計ログとともに思想を資産化しています。

詳細な経緯や設計思想は [`docs/design-log.md`](./docs/design-log.md) に記録しています。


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

