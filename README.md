<div align="center">

# .dotfiles

**Personal, portable configuration for my terminal-centric workflow.**

Version-controlled, symlink-deployed, and reproducible on any machine in minutes.

![Linux](https://img.shields.io/badge/Linux-any%20distro-FCC624?style=flat&logo=linux&logoColor=black)
![macOS](https://img.shields.io/badge/macOS-supported-000000?style=flat&logo=apple&logoColor=white)
![WSL](https://img.shields.io/badge/Windows-WSL2-0078D6?style=flat&logo=windows&logoColor=white)
![Shell](https://img.shields.io/badge/Shell-zsh-F15A24?style=flat&logo=zsh&logoColor=white)
![Editor](https://img.shields.io/badge/Editor-LazyVim-57A143?style=flat&logo=neovim&logoColor=white)
[![License](https://img.shields.io/badge/License-MIT-blue?style=flat)](LICENSE)

</div>

---

> [!NOTE]
> These are **my** dotfiles, tuned for my workflow. Feel free to browse and borrow,
> but don't install them blindly — read through the configs first and take what's useful.

## Table of Contents

- [Overview](#overview)
- [Platform Support](#platform-support)
- [Repository Layout](#repository-layout)
- [Prerequisites](#prerequisites)
- [Installation](#installation)
- [Post-Install](#post-install)
- [Cheat Sheet](#cheat-sheet)
- [Machine-Specific Settings](#machine-specific-settings)
- [Maintenance](#maintenance)
- [Acknowledgements](#acknowledgements)
- [License](#license)

## Overview

| Component   | Tool                                                                              | Config                  |
| ----------- | --------------------------------------------------------------------------------- | ----------------------- |
| Dotfile manager | [rcm](https://github.com/thoughtbot/rcm)                                      | `rcrc`                  |
| Shell       | zsh + [Oh My Zsh](https://ohmyz.sh)                                               | `zshrc`, `zshplugin.sh` |
| Prompt      | [Starship](https://starship.rs)                                                   | `config/starship.toml`  |
| Multiplexer | [tmux](https://github.com/tmux/tmux) + [TPM](https://github.com/tmux-plugins/tpm) | `tmux.conf`             |
| Editor      | [Neovim](https://neovim.io) + [LazyVim](https://www.lazyvim.org)                  | `config/nvim/`          |
| Terminal    | [kitty](https://sw.kovidgoyal.net/kitty/)                                         | `config/kitty/`         |
| System info | [fastfetch](https://github.com/fastfetch-cli/fastfetch) + [FastCat](https://github.com/m3tozz/FastCat) themes | *(see [Post-Install](#post-install))* |
| System info | [neofetch](https://github.com/dylanaraps/neofetch)                                | `config/neofetch/`      |
| Font        | [CaskaydiaCove Nerd Font](https://www.nerdfonts.com)                              | —                       |

## Platform Support

| Platform                              | Status | Notes                                                                 |
| ------------------------------------- | :----: | --------------------------------------------------------------------- |
| Linux (Arch, Debian/Ubuntu, Fedora, …) |   ✅   | Primary target.                                                       |
| macOS                                 |   ✅   | Use [Homebrew](https://brew.sh). zsh is already the default shell.    |
| Windows (WSL2)                        |   ✅   | Everything runs inside WSL. kitty is optional — Windows Terminal works fine; install the Nerd Font on the **Windows** side. |

## Repository Layout

```text
~/.dotfiles
├── config/                 # → symlinked into ~/.config/
│   ├── kitty/
│   ├── neofetch/
│   ├── nvim/               # LazyVim starter + custom dashboard
│   └── starship.toml
├── local/bin/              # → ~/.local/bin/  (personal scripts, on $PATH)
│   ├── claude-sessions     # browse / preview / delete Claude Code sessions
│   └── kitty-theme         # interactive kitty theme picker
├── rcrc                    # → ~/.rcrc  (rcm settings, e.g. excludes)
├── ssh/                    # SSH config template, copied by hand (see Post-Install)
├── tmux.conf               # → ~/.tmux.conf
├── zshrc                   # → ~/.zshrc
└── zshplugin.sh            # → ~/.zshplugin.sh  (installs external OMZ plugins)
```

Symlinks are managed by [rcm](https://github.com/thoughtbot/rcm): every file in
`~/.dotfiles` is linked to the same path in `$HOME` with a leading dot, so
`zshrc` → `~/.zshrc` and `config/nvim/init.lua` → `~/.config/nvim/init.lua`.
Files are linked one by one (directories are created as real directories), so runtime
state such as caches and plugin dirs never ends up in the repo.
Paths listed in `EXCLUDES` in `rcrc` (`README.md`, `LICENSE`, `ssh/`) are skipped.

## Prerequisites

Required: `git`, `curl`, `zsh`, `rcm`, `tmux`, `neovim`, `starship`, `eza`, `tree`.
Optional: `kitty`, `fastfetch`, `neofetch`, a Nerd Font.

<details open>
<summary><b>Arch / Arch-based</b></summary>

```bash
sudo pacman -S --needed git curl zsh tmux neovim starship eza tree kitty fastfetch neofetch ttf-cascadia-code-nerd
paru -S --needed rcm   # rcm is in the AUR
```

</details>

<details>
<summary><b>Debian / Ubuntu / WSL (Ubuntu)</b></summary>

```bash
sudo apt update
sudo apt install -y git curl zsh rcm tmux eza tree fastfetch neofetch kitty

# Starship (not in older apt repos)
curl -sS https://starship.rs/install.sh | sh
```

> [!TIP]
> The `neovim` package in apt is often too old for LazyVim (needs a recent release).
> Install it from the [official releases](https://github.com/neovim/neovim/releases)
> or via [Homebrew on Linux](https://docs.brew.sh/Homebrew-on-Linux) instead.
> `fastfetch` is only in apt on newer releases (Ubuntu 24.10+, Debian 13+). On older ones, use the
> [fastfetch PPA or release .deb](https://github.com/fastfetch-cli/fastfetch#installation).
> On older Ubuntu releases `eza` may be missing — see the [eza install guide](https://github.com/eza-community/eza/blob/main/INSTALL.md).

</details>

<details>
<summary><b>Fedora</b></summary>

```bash
sudo dnf install -y git curl zsh rcm tmux neovim eza tree kitty fastfetch neofetch
curl -sS https://starship.rs/install.sh | sh
```

</details>

<details>
<summary><b>macOS (Homebrew)</b></summary>

```bash
brew install git rcm tmux neovim starship eza tree fastfetch neofetch
brew install --cask kitty font-caskaydia-cove-nerd-font
```

</details>

> [!TIP]
> Package names drift between distros and releases — if something isn't found, search
> your package manager or fall back to the tool's official installer.

### Nerd Font

Icons in the prompt, `eza`, and Neovim need a [Nerd Font](https://www.nerdfonts.com/font-downloads).
Grab **CaskaydiaCove Nerd Font** and set it in your terminal.
On **WSL**, install it on Windows and select it in Windows Terminal → Settings → Profile → Appearance.

### Toolchains referenced in `zshrc`

These are loaded on shell startup. Install the ones you need, or comment out the lines.
(Oh My Zsh is installed by `zshplugin.sh`, see [step 3](#3-oh-my-zsh--plugins).)

| Tool                                 | Install                                                                                         |
| ------------------------------------ | ----------------------------------------------------------------------------------------------- |
| [nvm](https://github.com/nvm-sh/nvm) | See [nvm install](https://github.com/nvm-sh/nvm#installing-and-updating) — and the note below   |
| [Bun](https://bun.sh)                | `curl -fsSL https://bun.sh/install \| bash`                                                     |
| [SDKMAN!](https://sdkman.io)         | `curl -s "https://get.sdkman.io" \| bash`                                                       |

> [!IMPORTANT]
> `zshrc` currently sources nvm from `/usr/share/nvm/init-nvm.sh` (the Arch package path).
> On other platforms nvm lives in `~/.nvm` — swap to the commented `NVM_DIR` block in `zshrc`.

## Installation

### 1. Clone

```bash
git clone https://github.com/heyardhi/dotfiles.git ~/.dotfiles
```

> [!IMPORTANT]
> Clone to **`~/.dotfiles`** exactly — `tmux.conf` and some zsh aliases reference that path.

### 2. Symlink with rcm

```bash
RCRC=~/.dotfiles/rcrc rcup -v
```

`rcup` links every file in `~/.dotfiles` into `$HOME` (see [Repository Layout](#repository-layout)).
`RCRC=...` is needed only the first time: it reads the repo's `rcrc`, which also gets
linked to `~/.rcrc`. After that, plain `rcup` is enough.

Preview what would be linked with `lsrc`, and remove the links with `rcdn`.

> [!NOTE]
> `rcup` does not check whether an app is installed: it links every file it finds. A config
> for a missing app does nothing until you install the app.
> If a real file is already at the target path, `rcup` asks before overwriting it
> (`-f` overwrites without asking). Back up anything you want to keep first.

> [!WARNING]
> **WSL:** keep the repo inside the Linux filesystem (`~/.dotfiles`), **not** under
> `/mnt/c/...` — symlinks and file permissions misbehave on the Windows mount.

### 3. Oh My Zsh + plugins

```bash
bash ~/.zshplugin.sh
```

The script is idempotent. It:

1. checks that `zsh`, `git`, and `curl` are installed,
2. installs [Oh My Zsh](https://ohmyz.sh) if `~/.oh-my-zsh` doesn't exist. The installer
   runs with `KEEP_ZSHRC=yes`, so the symlinked `~/.zshrc` stays, and it offers to make zsh
   your default shell,
3. clones `zsh-syntax-highlighting`, `zsh-autosuggestions`, and `ohmyzsh-full-autoupdate`.

Restart your terminal afterwards.

### 4. tmux plugins

```bash
git clone https://github.com/tmux-plugins/tpm ~/.tmux/plugins/tpm
# then inside tmux: prefix (Ctrl+x) + I  → install plugins
```

### 5. Neovim

Just launch `nvim` — [lazy.nvim](https://github.com/folke/lazy.nvim) bootstraps itself and
installs every plugin pinned in `lazy-lock.json`.

## Post-Install

**kitty theme** — themes come from [dexpota/kitty-themes](https://github.com/dexpota/kitty-themes),
which lives outside this repo:

```bash
git clone --depth 1 https://github.com/dexpota/kitty-themes.git ~/.config/kitty/kitty-themes
```

Then switch themes with the bundled picker:

```bash
kitty-theme              # numbered list: type a number to apply, text to filter, q to quit
kitty-theme Dracula      # apply directly
kitty-theme --list       # list theme names
kitty-theme --current    # show the active theme
```

It rewrites the `include kitty-themes/themes/<name>.conf` line in `kitty.conf` and every
running kitty reloads right away. `kitty.conf` is a symlink, so the change lands in this repo:
commit it to keep the same theme on your other machines.

Skip this if you don't use kitty.

**FastCat (fastfetch themes)** — clone it into the
[XDG data directory](https://specifications.freedesktop.org/basedir-spec/latest/) instead of `$HOME`:

```bash
git clone --depth 1 https://github.com/m3tozz/FastCat.git "${XDG_DATA_HOME:-$HOME/.local/share}/fastcat"
```

Then run `fastcat` (alias in `zshrc`) to pick a theme.

> [!WARNING]
> Applying a theme runs `rm -rf ~/.config/fastfetch` and copies the theme in as plain files.
> Never clone FastCat inside `~/.config/fastfetch`. To keep a theme you like in this repo,
> track it afterwards with `mkrc ~/.config/fastfetch`.

**SSH config** — `ssh/config` is a template with placeholders for GitHub, GitLab, and a VPS.
`rcup` skips it, so copy it by hand:

```bash
mkdir -p ~/.ssh && chmod 700 ~/.ssh
cp -i ~/.dotfiles/ssh/config ~/.ssh/config   # -i asks before overwriting
chmod 600 ~/.ssh/config
```

Then edit `~/.ssh/config`: replace the placeholders and remove the hosts you don't use.

| Placeholder       | Replace with                                                      |
| ----------------- | ----------------------------------------------------------------- |
| `<private-ssh>`   | Path to that host's private key, e.g. `~/.ssh/id_ed25519_github`  |
| `<nickname-host>` | Any short name for the VPS, e.g. `myvps` (used as `ssh myvps`)    |
| `<public-ip-vps>` | IP address or domain of the VPS                                   |
| `<username-vps>`  | Login user on the VPS                                             |

No key yet? Create one per host, then add the `.pub` file to your GitHub / GitLab account
or to `~/.ssh/authorized_keys` on the VPS:

```bash
ssh-keygen -t ed25519 -f ~/.ssh/<filename> -C "comment"
```

Test the connections:

```bash
ssh -T git@github.com
ssh -T git@gitlab.com
ssh <nickname-host>
```

> [!WARNING]
> Put real values only in `~/.ssh/config`. Keep the placeholders in `ssh/config`, since that
> file is committed to this repo.

## Cheat Sheet

### tmux (prefix = `Ctrl + x`)

| Keys                         | Action                             |
| ---------------------------- | ---------------------------------- |
| `prefix + h` / `v`           | Split horizontal / vertical        |
| `Alt + h j k l`              | Move between panes (no prefix)     |
| `Shift + ←/→`, `Alt + H / L` | Previous / next window (no prefix) |
| `prefix + n`                 | New window                         |
| `prefix + ,`                 | Rename window                      |
| `prefix + k`                 | Kill window (confirm)              |
| `prefix + ;`                 | Command prompt                     |
| `prefix + r`                 | Reload config                      |
| `Ctrl + l`                   | Clear screen + scrollback          |

> New interactive shells auto-attach to a tmux session named `main`
> (skipped inside VS Code, as root, or if already in tmux).

> [!TIP]
> On **macOS**, `Alt`-based bindings need the Option key to act as Meta —
> in kitty set `macos_option_as_alt yes`; in iTerm2 set Option to `Esc+`.

### Shell aliases (highlights)

| Alias                        | Expands to                    |
| ---------------------------- | ----------------------------- |
| `l`, `ll`, `la`, `lal`, `lt` | `eza` listings with icons     |
| `lst.` / `lst..` / `lst...`  | `tree` view, 1–3 levels deep  |
| `vim`                        | `nvim`                        |
| `zshconf` / `zshref`         | Edit / reload `~/.zshrc`      |
| `tmuxconf` / `kittyconf`     | Edit tmux / kitty config      |
| `fastcat`                    | Open the FastCat theme picker |
| `.2` … `.5`                  | Jump up N directories         |
| `pu` / `pi` / `pr` / `ps`    | `pacman` shortcuts *(Arch only)* |
| `pri` / `prr` / `prs`        | `paru` shortcuts *(Arch only)*   |

> [!WARNING]
> `rm` is aliased to `rm -rf`, and `ps` is overridden by a pacman alias.
> Use `\rm` / `\ps` (or `command ps`) to bypass them.

## Machine-Specific Settings

Review these when setting up a new machine:

| File                    | What to check                                                    |
| ----------------------- | ---------------------------------------------------------------- |
| `zshrc`                 | nvm source path, bun / SDKMAN / `~/.local/bin` paths, pacman/paru aliases on non-Arch systems |
| `config/kitty/kitty.conf` | Font family, opacity/blur, theme include path                  |
| `tmux.conf`             | Config reload path (`~/.dotfiles/tmux.conf`)                     |

**Tip:** keep per-machine tweaks and secrets in an untracked `~/.zshrc.local` and add
this line to the end of `zshrc`:

```bash
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local
```

## Maintenance

```bash
# Pull changes on another machine, then link any new files
git -C ~/.dotfiles pull && rcup

# Track a new config file (moves it into ~/.dotfiles and symlinks it back)
mkrc ~/.config/foo/foo.conf

# Update tools
omz update                            # Oh My Zsh (also auto-updated by plugin)
nvim --headless "+Lazy! sync" +qa     # Neovim plugins (commit the new lazy-lock.json)
# tmux: prefix + U
```

**Never commit secrets.** Tokens, SSH keys, and API keys belong in `~/.zshrc.local`
or another untracked file — not in this repo.

## Acknowledgements

- [LazyVim/starter](https://github.com/LazyVim/starter)
- [jimeh/tmux-themepack](https://github.com/jimeh/tmux-themepack)
- [dexpota/kitty-themes](https://github.com/dexpota/kitty-themes)
- [m3tozz/FastCat](https://github.com/m3tozz/FastCat)
- [thoughtbot/rcm](https://github.com/thoughtbot/rcm)
- [Starship](https://starship.rs) & [Oh My Zsh](https://ohmyz.sh)

## License

[MIT](LICENSE) © 2026 Ardhi Harry

`config/nvim/` is based on [LazyVim/starter](https://github.com/LazyVim/starter) and keeps its
original [Apache 2.0](config/nvim/LICENSE) license.