# Neovim config

My Neovim setup, built on [NvChad](https://nvchad.com) v2.5 with the Catppuccin theme.

**New computer?** Use the installer in [dotfiles](https://github.com/kobeprior99/dotfiles). It sets up this config, zsh and every dependency on macOS or Ubuntu.

## Just this config

```sh
git clone https://github.com/kobeprior99/nvim.git ~/.config/nvim
nvim
```

Then install the language servers from inside Neovim:

```vim
:MasonInstall lua-language-server stylua html-lsp css-lsp ruff basedpyright texlab
```

You need Neovim 0.12+, git, a C compiler, `tree-sitter` (CLI), `ripgrep`, Node, Python 3, `clangd` and a [Nerd Font](https://www.nerdfonts.com) (I use JetBrainsMono). LaTeX also needs `latexmk`, plus Skim on macOS for PDF sync.

## Keys worth knowing

Leader is `<space>`.

| Keys | Action |
| --- | --- |
| `jk` | Leave insert mode |
| `s` + letters | Jump anywhere on screen |
| `gd` / `Ctrl-O` | Go to definition / back |
| `<leader>fw` | Search text in the project |
| `<leader>ft` | List TODOs |
| `<leader>fm` | Format the file |
| `<leader>zf` | Toggle all folds |
| `ysiw"` / `cs"'` / `ds"` | Add / change / delete surrounding characters |
| `\ll` / `\lv` | Compile LaTeX / view the PDF |
