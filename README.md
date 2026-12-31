# my dotfiles

1. install brew
https://brew.sh/
2. install tools
```
brew install git gh ghq peco tmux neovim goenv nodenv terminal-notifier the_platinum_searcher
brew install --cask hyper
```
3. install dotfiles
```
cd ~/
git clone git@github.com:sairoutine/dotfiles.git
```
4. exec dotfilesLink.sh (sudo は付けない)
```
cd ~/dotfiles/
./dotfilesLink.sh
```
既存の実ファイルは `<name>.bak.<日時>` に退避される。

5. create ~/.zshrc.local
マシン固有の設定 (goenv / nodenv の初期化、GOPATH、PATH など) は `~/.zshrc.local` に書く。`.zshrc` の最後で読み込まれる。
```
export GOENV_ROOT="$HOME/.goenv"
eval "$(goenv init -)"
export GOPATH="$HOME/go"
export PATH="$GOPATH/bin:$PATH"
```

6. setup vim
nvim を起動すると dein.vim と プラグインが自動でインストールされる。
Go 開発用のツール (gopls など) は `GOBIN=~/go/bin go install golang.org/x/tools/gopls@latest` のように手動で入れる。
