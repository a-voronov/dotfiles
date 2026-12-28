# Dotfiles 🌞

A reproducible macOS development environment powered by [mise](https://mise.jdx.dev/).

![OneDark | OneLight](terminal/showcase/screenshot.png)

## What's included

- **Zsh** — shell configuration, aliases and environment.
- **Git** — global configuration and ignore rules.
- **Terminal** — color schemes and Hack Nerd Font Mono.
- **Tmux** — terminal multiplexer with TPM and Powerline.
- **Neovim** — Lua-based editor configuration with lazy.nvim.
- **macOS** — system preferences and defaults.
- **Mise** — development tools, dotfile management and bootstrap tasks.

## Installation

Install [mise](https://mise.jdx.dev/):

```sh
curl https://mise.run | sh
```

Bootstrap the workstation:

```sh
~/.local/bin/mise bootstrap \
    --from git@github.com:a-voronov/dotfiles.git \
    --from-dir ~/.dotfiles \
    --config-dir mise
```

The custom bootstrap task installs `tree`, TPM and tmux plugins, and Hack Nerd Font Mono.

Reload the shell with `exec zsh`.

> If existing dotfiles conflict with deployment, back them up and rerun bootstrap with `--force-dotfiles`.

### Optional system configuration

Apply macOS preferences and configure Apple Terminal separately:

```sh
mise run -g configure-macos
mise run -g configure-terminal
```

These tasks are opt-in. The Terminal task imports OneLight and OneDark and selects OneDark as the default and startup profile.

Restart Terminal after configuration.

### Tmux

Start tmux:

```sh
tmux
```

Plugins are managed by [TPM](https://github.com/tmux-plugins/tpm), including [tmux-powerline](https://github.com/erikw/tmux-powerline).

Use `prefix + I` to install any missing plugins.

### Neovim

Start Neovim:

```sh
nvim
```

Plugins are installed automatically through lazy.nvim.

See the [Neovim configuration](nvim/README.md) for keybindings and additional information.

## Update

```sh
cd ~/.dotfiles
git pull
mise upgrade
mise dot apply
mise run bootstrap
```

Update application plugins independently:

| Application | Command |
| - | - |
| Tmux | `prefix + U` |
| Neovim | `:Lazy sync` |

## Configuration

Dotfiles are symlinked from the repository, so changes take effect without redeployment, subject to application reload requirements.

| Configuration | Location |
| - | - |
| Zsh | `~/.zshrc` |
| Git | `~/.config/git/` |
| Mise | `~/.config/mise/` |
| Tmux | `~/.tmux.conf` |
| Powerline | `~/.config/tmux-powerline/` |
| Neovim | `~/.config/nvim/` |
| Fonts | `~/Library/Fonts/` |

Preview and inspect dotfile deployment:

```sh
mise dot apply --dry-run
mise dot status
```

## Credits

- [mise](https://mise.jdx.dev/)
- macOS configuration based on https://mths.be/macos
- [tmux-powerline](https://github.com/erikw/tmux-powerline)
- [lazy.nvim](https://github.com/folke/lazy.nvim)
- [Nerd Fonts](https://github.com/ryanoasis/nerd-fonts)
