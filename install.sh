#!/usr/bin/env bash
# Symlink dotfiles into $HOME. Replaced real files are moved to <file>.bak.
set -euo pipefail
DIR="$(cd "$(dirname "$0")" && pwd)"

link() { # link <repo file> <target>
  local src="$DIR/$1" dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -e "$dst" && ! -L "$dst" ]]; then mv "$dst" "$dst.bak"; echo "backup: $dst.bak"; fi
  ln -sfn "$src" "$dst"; echo "linked: $dst -> $src"
}

link .zshrc ~/.zshrc
link .tmux.conf ~/.tmux.conf
for s in tmux-sessionizer find-sessionizer rgf; do
  chmod +x "$DIR/$s"
  link "$s" ~/.local/bin/scripts/"$s"
done
