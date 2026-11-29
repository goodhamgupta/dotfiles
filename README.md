# Dotfiles

This repository contains my configurations file for a few tools.

## Rex

The Rex configuration is stored in `rex/init.lua`. Link it into place after cloning
this repository (back up an existing `~/.config/rex/init.lua` first):

```sh
mkdir -p ~/.config/rex
ln -s ~/shubham/dotfiles/rex/init.lua ~/.config/rex/init.lua
```

## Zsh (macOS)

`zshrc` and `zprofile` contain the current shell setup for Homebrew at
`/opt/homebrew`. Back up existing `~/.zshrc` and `~/.zprofile` files, then link them:

```sh
ln -s ~/shubham/dotfiles/zshrc ~/.zshrc
ln -s ~/shubham/dotfiles/zprofile ~/.zprofile
```
