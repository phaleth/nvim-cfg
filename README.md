# Neovim config

Put the config into

```
~/.config/nvim/
```

On FreeBSD install the following

```sh
sudo pkg install tree-sitter-cli
```

```sh
sudo pkg install lua-language-server
# after installation
cp /usr/local/share/examples/lua-language-server/neovim.luarc.json ~/.config/nvim/.luarc.json
```

```sh
sudo pkg install xclip
```

`neo-tree` plugin requires nerd fonts.

Assuming terminal is set to use `DejaVu Sans Mono` font or one of it's derivatives.

```sh
sudo pkg install nerd-fonts-dejavusansmono
fc-cache -f
```
