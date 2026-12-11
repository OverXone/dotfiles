# dotfiles

My configs, managed with [GNU stow](https://www.gnu.org/software/stow/). Each folder is a package that mirrors its path inside `$HOME`.

| Package   | What it has                     |
|-----------|---------------------------------|
| zsh       | `.zshrc` (oh-my-zsh + starship) |
| nvim      | Neovim config (lazy.nvim)       |
| kitty     | kitty terminal                  |
| fastfetch | fastfetch layout                |
| git       | global gitignore                |

## Install

```sh
git clone git@github.com:OverXone/dotfiles.git ~/dotfiles
cd ~/dotfiles
./install.sh          # everything
./install.sh nvim zsh # only some
```

If a file already exists in `$HOME`, stow refuses to overwrite it. Move it away first, or use `stow --adopt <pkg>` to pull it into the repo and then check `git diff`.
