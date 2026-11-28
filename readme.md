# dotfiles

My zsh, tmux and i3 config for Linux, and three fzf scripts that open projects and files in tmux sessions.

The Mac setup is on the `workspace/personal-mac` branch. The scripts and the tmux key bindings are the same on both branches.

```text
.
├── .zshrc            # zsh: oh-my-zsh, powerlevel10k, Linux paths
├── .tmux.conf        # prefix Ctrl-Space, script keys, tpm plugins
├── tmux-sessionizer  # pick a project folder, open its tmux session
├── find-sessionizer  # pick a file, open it in nvim in its project session
├── rgf               # live ripgrep search, open the match in nvim
└── i3                # i3 window manager config
```

## Install

You need oh-my-zsh with powerlevel10k, and tpm in `~/.tmux/plugins/tpm`. On Debian or Ubuntu:

```sh
sudo apt install zsh tmux neovim fzf ripgrep fd-find bat i3
```

Debian names the tools `fdfind` and `batcat`. The scripts look for both names.

Clone the repo and link the files:

```sh
git clone git@github.com:makbari/dotfiles.git ~/projects/dotfiles
cd ~/projects/dotfiles
ln -s "$PWD/.zshrc" ~/.zshrc
ln -s "$PWD/.tmux.conf" ~/.tmux.conf
mkdir -p ~/.local/bin/scripts ~/.config/i3
for s in tmux-sessionizer find-sessionizer rgf; do ln -s "$PWD/$s" ~/.local/bin/scripts/$s; done
ln -s "$PWD/i3" ~/.config/i3/config
```

`ln -s` stops if a file already exists. Move or merge your current file first.

After that, press `prefix r` to reload tmux and `prefix I` to install the plugins.

## zsh

`.zshrc` loads oh-my-zsh with the powerlevel10k theme, nvm, pnpm, deno, Rust (cargo) and Go. It binds `Ctrl-R` to a fzf history search and sets `EDITOR=nvim`. It uses `/home/moha` paths, so edit those for a different user.

Aliases: `lg` (lazygit), `ld` (lazydocker), `nv` (nvim in the current folder), `please` (sudo), and `tmux` with `TERM=screen-256color-bce`.

## tmux keys

The prefix is `Ctrl-Space`.

| Key | Action |
|---|---|
| `prefix f` | Run `tmux-sessionizer` |
| `prefix g` | Run `find-sessionizer` |
| `prefix F` | Run `rgf` in the current pane's folder |
| `prefix [` | Split the pane top and bottom |
| `prefix ]` | Split the pane side by side |
| `prefix h` `j` `k` `l` | Move between panes |
| `prefix ^` | Go to the last window |
| `prefix x` | Close the pane (asks first) |
| `prefix X` | Close the window (asks first) |
| `prefix c` | New session |
| `prefix D` | Open `TODO.md` in nvim, or `~/projects/todo.md` if the folder has none |
| `prefix r` | Reload `~/.tmux.conf` |

The script keys have no `-r` (repeat) flag. With `-r`, tmux keeps reading keys for 500 ms after the binding, so fast `j`/`k` presses meant for fzf moved panes instead.

## Scripts

All three use fzf to pick something and nvim to open it. The sessionizers name a session after the project folder, so a file opened with `find-sessionizer` lands in the same session that `tmux-sessionizer` opens for that project.

```text
prefix f → tmux-sessionizer [dir]
  fzf over the folders one level under ~/projects, ~/projects/rust, ...
  session = folder name; create it if missing
  attach (outside tmux) or switch-client (inside tmux)

prefix g → find-sessionizer [file]
  fzf over every file under ~/projects (fd, skips .git)
  project = git root of the file, else its top folder under ~/projects
  create the session if missing (window 1: a shell in the project root)
  open the file in nvim in a new window, then attach or switch

prefix F → rgf [dir]
  cd to the git root of the current folder (or to dir)
  empty list until you type; each keystroke reruns rg, with a bat preview
  Enter opens the match in nvim at that line
```

Pass a path as the first argument to skip fzf. Quitting nvim closes only its own window, so the session and its shell stay open.

To change where `tmux-sessionizer` looks for projects, edit the `find` line in the script.
