# vimrc

My simple VIM config.

> [!NOTE]
> This config is opinionated and created by Abanoub Hanna, for Abanoub Hanna. You can use it as you like.

## installation

To use this simple VIM config, you call follow these two steps:

1. clone this repo in `~/.config/vim`

```sh
git clone https://github.com/abanoubha/vim-config.git ~/.config/vim
```

2. hook the config in Fish shell by creating this file in `~/.config/fish/conf.d/vim-config.fish`:

```sh
#!/usr/bin/env fish

if test -f ~/.config/vim/vimrc
    alias vim 'vim -u ~/.config/vim/vimrc'
end
```

## content of this vim config

- syntax highlighting via `syntax on`
- set tab width to 2 spaces
- show relative line numbers via `set number relativenumber`
- status line
- set encoding to utf-8
- remove any trailing spaces via `autocmd BufWritePre * %s/\s\+$//e`
- set copy paste clipboard
- comment Arabic settings/config (for later specific use cases)
- set terminal to bi-directional via `set termbidi`
- sane search by `set ignorecase smartcase incsearch hlsearch showcmd`
- some simple key mappings
- handle large/huge text files better

## my other configs / dotfiles

- vim config (this repo)
- [nvim config](https://github.com/abanoubha/nvim)
- fish shell config (currently private)
- [ghostty config](https://github.com/abanoubha/ghostty)

