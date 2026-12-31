#!/bin/sh

# usage: ./dotfilesLink.sh
# sudo で実行しない (リンクが root 所有になり、ユーザー権限で編集できなくなるため)

set -eu

if [ "$(id -u)" -eq 0 ]; then
	echo "sudo を付けずに実行してください" >&2
	exit 1
fi

# このスクリプトがあるディレクトリ (= dotfiles の場所)
DIR=$(cd "$(dirname "$0")" && pwd)

# 既存の実ファイルは <name>.bak.<日時> に退避してからリンクを張る
link() {
	src="$DIR/$1"
	dst="$2"
	if [ -e "$dst" ] && [ ! -L "$dst" ]; then
		backup="$dst.bak.$(date +%Y%m%d%H%M%S)"
		echo "backup: $dst -> $backup"
		mv "$dst" "$backup"
	fi
	ln -snf "$src" "$dst"
}

mkdir -p ~/.config/nvim ~/.hyper_plugins/local
mkdir -p ~/.ssh && chmod 700 ~/.ssh

link .vimrc ~/.vimrc
link .vimrc ~/.config/nvim/init.vim
link .vim ~/.vim
link .claude ~/.claude
link .gitconfig ~/.gitconfig
link .gitignore_global ~/.gitignore_global
link .zshrc ~/.zshrc
link .npmrc ~/.npmrc
link .eslintrc.json ~/.eslintrc.json
link .tmux.conf ~/.tmux.conf
link .ssh/config ~/.ssh/config
link .gdbinit ~/.gdbinit
link .railsrc ~/.railsrc
link .hyper.js ~/.hyper.js
link .hyper_plugins/local/shift-enter-newline ~/.hyper_plugins/local/shift-enter-newline
chmod 0600 "$DIR/.ssh/config"
