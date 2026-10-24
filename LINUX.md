# Install on Linux

Tested layout: Debian/Ubuntu (WSL2 works too). Adjust the package manager for other distros.

## 1. Install tools

```bash
sudo apt update
sudo apt install -y git curl unzip build-essential tmux ripgrep fd-find
```

Neovim from apt is usually too old. Install a current release:

```bash
curl -LO https://github.com/neovim/neovim/releases/latest/download/nvim-linux-x86_64.tar.gz
sudo tar -C /opt -xzf nvim-linux-x86_64.tar.gz
sudo ln -sf /opt/nvim-linux-x86_64/bin/nvim /usr/local/bin/nvim
```

WezTerm (skip on WSL, use the Windows install instead): https://wezterm.org/install/linux.html

## 2. Get the config

```bash
git clone https://github.com/harrington-william/dotfiles.git ~/.config
```

If `~/.config` already exists, clone elsewhere and copy in `wezterm/`, `tmux/`, `git/`, `nvim/`:

```bash
git clone https://github.com/harrington-william/dotfiles.git ~/dotfiles
cp -r ~/dotfiles/{wezterm,tmux,git,nvim} ~/.config/
```

## 3. Font

Install MesloLGS NF (regular, bold, italic, bold italic) from
https://github.com/romkatv/powerlevel10k-media into `~/.local/share/fonts`, then run `fc-cache -fv`.

## 4. First run

- `nvim`: lazy.nvim installs plugins, Mason installs language servers (some need `node`).
- `tmux`: reads `~/.config/tmux/tmux.conf` automatically (tmux 3.1+). Reload with `prefix` + `r`.
- `wezterm`: picks up `~/.config/wezterm/wezterm.lua`. The macOS and Windows blocks are skipped on Linux.
