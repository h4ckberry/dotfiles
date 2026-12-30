# dotfiles

[chezmoi](https://www.chezmoi.io/) で管理。`.vimrc` は全端末、Ghostty / herdr の設定は Mac のみに配布する。

## 初回

Mac:

```sh
brew install chezmoi
chezmoi init https://github.com/h4ckberry/dotfiles.git
chezmoi diff     # 既存の設定がどう変わるか確認
chezmoi apply
brew bundle --file ~/.local/share/chezmoi/Brewfile
```

取得専用の端末: chezmoi を入れて `chezmoi init https://github.com/h4ckberry/dotfiles.git` → `chezmoi diff` → `chezmoi apply`

Codespaces: GitHub の Settings → Codespaces → Automatically install dotfiles でこのリポジトリを選ぶ。

## 最新化

```sh
chezmoi update
```

## 変更の共有

```sh
chezmoi re-add
chezmoi cd       # 原本のディレクトリに移動
git add -A && git commit -m "Update" && git push
```
