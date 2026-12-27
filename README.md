# 🌞 Dotfiles

macOS development environment and application configuration managed with [mise](https://mise.jdx.dev/).

- Declarative CLI tools and development environments.
- Symlink-based dotfile deployment.
- Zsh and Git configuration.
- One Dark and One Light themes for Apple Terminal.
- macOS preferences.

## Installation

### Prerequisites

- macOS with Xcode Command Line Tools (`xcode-select --install`).
- SSH access to the dotfiles repository on GitHub.
- Back up existing `.zshrc`, `.gitconfig`, `~/.config/git/ignore` and `~/.config/mise` before deployment.

### Bootstrap

Install mise:

```sh
curl -fsSL https://mise.run | sh
```

Bootstrap the workstation:

```sh
~/.local/bin/mise bootstrap \
    --from git@github.com:a-voronov/dotfiles.git \
    --from-dir ~/.dotfiles \
    --config-dir mise
```

If existing dotfiles conflict with deployment, back them up and rerun bootstrap with `--force-dotfiles`.

The bootstrap process:

- Clones the repository into `~/.dotfiles`.
- Links `mise/` to `~/.config/mise`.
- Deploys Git and Zsh configuration as symbolic links.
- Installs the tools declared in `mise/config.toml`.
- Runs the custom bootstrap task to build and install `tree` if needed.

Reload the shell:

```sh
exec zsh
```

The Zsh configuration adds `~/.local/bin` to `PATH` and activates mise. No additional shell setup is required.

### Optional system configuration

Apply macOS preferences and configure Apple Terminal separately:

```sh
mise run -g configure-macos
mise run -g configure-terminal
```

These tasks are opt-in and are not executed during subsequent bootstrap runs.

## Usage

### Workstation management

- `mise bootstrap` — synchronize the workstation with its configuration.
- `mise bootstrap --update` — pull repository updates and synchronize.
- `mise bootstrap --dry-run` — preview bootstrap changes.
- `mise dot apply` — deploy dotfiles without running the full bootstrap.
- `mise dot apply --dry-run` — preview dotfile changes.
- `mise dot status` — inspect deployed dotfiles.

### Tool management

- `mise ls` — list installed tools and active versions.
- `mise install` — install missing declared tools.
- `mise upgrade` — upgrade tools within configured version constraints.
- `mise use -g <tool>@<version>` — install and declare a global tool.
- `mise unuse -g <tool>` — remove a global tool declaration and prune unused versions by default.
- `mise prune --dry-run` — preview unused tool versions.
- `mise prune --tools` — remove unused tool installations.
- `mise self-update` — update mise itself.
- `mise doctor` — diagnose configuration and environment issues.

### Tasks

- `mise tasks` — list available tasks.
- `mise run -g install-tree` — build and install the original Unix `tree` utility.
- `mise run -g configure-macos` — apply macOS preferences.
- `mise run -g configure-terminal` — import Terminal profiles and set OneDark as the default.
- `mise run -g cleanup` — preview unused tool versions.

Run workstation commands from your home directory to avoid unrelated project configuration.

Use `mise bootstrap` to synchronize tools and dotfile mappings. The custom `bootstrap` task is invoked as part of this process and does not need to be run separately.

## Repository layout

```text
dotfiles/
├── .gitignore
├── README.md
├── git/
│   ├── config
│   └── ignore
├── macos/
│   └── defaults.sh
├── mise/
│   ├── config.toml
│   ├── conf.d/
│   │   └── dotfiles.toml
│   └── tasks/
│       ├── cleanup
│       ├── configure-macos
│       ├── configure-terminal
│       └── install-tree
├── terminal/
│   ├── OneDark.terminal
│   └── OneLight.terminal
└── zsh/
    └── zshrc
```

## Configuration

### Global tools

Global tools are declared in [`mise/config.toml`](mise/config.toml). Language runtimes and project-specific SDKs can be declared in each project's `mise.toml`.

### Dotfiles

Deployment mappings are defined in [`mise/conf.d/dotfiles.toml`](mise/conf.d/dotfiles.toml).

| Source | Destination |
| --- | --- |
| `git/config` | `~/.gitconfig` |
| `git/ignore` | `~/.config/git/ignore` |
| `zsh/zshrc` | `~/.zshrc` |
| `mise/` | `~/.config/mise/` |

The checkout is expected at `~/.dotfiles`. If using another location, adjust the deployment mappings and task paths accordingly.

### Editing dotfiles

Deployed configuration files are symbolic links to the repository. Edit the repository files directly, or edit the linked files in your home directory with an editor that preserves symlinks. Changes are reflected at both paths without running bootstrap again. Reload the affected application if necessary.

For example, after editing the Zsh configuration:

```sh
source ~/.zshrc
cd ~/.dotfiles
git diff
git add zsh/zshrc
git commit -m "Update Zsh configuration"
git push
```

Use `mise bootstrap` after adding tools or changing deployment mappings, and `mise bootstrap --update` to pull and apply repository updates. Commit local changes before updating to avoid Git conflicts.

### macOS preferences

Apply system preferences explicitly:

```sh
mise run -g configure-macos
```

Preferences include keyboard, trackpad, Finder, Dock and screenshot settings. Some settings are macOS-version or hardware dependent.

## Terminal themes

- [One Dark](terminal/OneDark.terminal)
- [One Light](terminal/OneLight.terminal)

![OneDark | OneLight](terminal/showcase/screenshot.png)

Import both profiles and set OneDark as the default and startup theme:

```sh
mise run -g configure-terminal
```

## Notes

- `tree` is compiled with Apple Clang and installed under `~/.local`; it is not managed by mise's tool pruning.
- Global tool versions are set to `latest`; pin versions in `mise/config.toml` when exact reproducibility is needed.
