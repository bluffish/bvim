# bvim

Bowen's portable Neovim configuration, managed with
[lazy.nvim](https://github.com/folke/lazy.nvim).

## Requirements

- Neovim
- Git
- [ripgrep](https://github.com/BurntSushi/ripgrep) for live text search
- A [Nerd Font](https://www.nerdfonts.com/) for file icons

## Install

Clone the repository wherever you keep your configuration files, then run the
installer from the cloned directory:

```sh
git clone https://github.com/bluffish/bvim.git
cd bvim
./install.sh
nvim
```

The installer backs up an existing Neovim configuration and then links this
repository to `~/.config/nvim`. Plugins install automatically the first time
Neovim starts.

## Key mappings

The leader key is `Space`.

| Mapping | Action |
| --- | --- |
| `Space e` | Toggle the file tree |
| `Space ff` | Find files, including hidden files |
| `Space fg` | Search text in the current project |
| `Space w` | Save the current file |
| `Space q` | Quit the current window |
| `Ctrl-h/j/k/l` | Move between windows |
| `Esc` | Clear search highlighting |

`Space fg` uses `ripgrep`; install the `rg` command on each machine where you
want live text search.

## Update

From the cloned repository:

```sh
git pull
```

Inside Neovim, run `:Lazy sync` to synchronize plugins with `lazy-lock.json`.
