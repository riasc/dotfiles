# dotfiles

Terminal setup: **WezTerm** (window) + **zellij** (panes/sessions) + **fish** (shell) + **starship** (prompt).
Each top-level folder is a [GNU stow](https://www.gnu.org/software/stow/) package that mirrors `$HOME`.

## New machine (macOS or Linux)

```sh
git clone https://github.com/riasc/dotfiles.git ~/Documents/projects/dotfiles
cd ~/Documents/projects/dotfiles && ./install.sh          # auto: desktop on macOS / Linux with a display, else core
```

`install.sh` installs Homebrew packages, symlinks the configs with stow, and clones the nvim config. Pick a subset explicitly:

| command | links | use for |
| ------- | ----- | ------- |
| `./install.sh core` | fish, starship, zellij | servers, containers, headless boxes |
| `./install.sh desktop` | core + wezterm, alacritty | laptops, workstations |
| `./install.sh fish zellij` | exactly those folders | anything else |

- `Brewfile` is the CLI toolset for every machine; `Brewfile.desktop` holds macOS casks (wezterm, font, miniforge) and is only used for desktop packages on macOS.
- Linux: Homebrew needs `curl`, `git` and a C toolchain (Debian/Ubuntu: `sudo apt install build-essential curl git`). Homebrew has no Linux casks, so for desktop packages the script downloads the JetBrainsMono Nerd Font itself and asks you to install [WezTerm](https://wezterm.org/install/linux.html) manually.
- The configs only use a tool if it is installed (starship, zoxide, fzf, eza, bat, mamba). A machine without eza keeps the normal `ls`.
- Per-machine settings go in untracked `~/.config/fish/local.fish`.

## Layout

| package | links to | notes |
| ------- | -------- | ----- |
| `fish/` | `~/.config/fish/config.fish` | portable; machine-specific bits go in untracked `~/.config/fish/local.fish` |
| `wezterm/` | `~/.config/wezterm/wezterm.lua` | hides tab bar (zellij owns tabs), Option acts as Alt |
| `zellij/` | `~/.config/zellij/config.kdl` | only overrides; everything else is zellij's defaults |
| `starship/` | `~/.config/starship.toml` | |
| `alacritty/` | `~/.config/alacritty/alacritty.yml` | legacy |
| nvim | [riasc/nvim](https://github.com/riasc/nvim) | separate repo, cloned by `install.sh` |

## How stow is used

Every top-level **folder** is a stow package and gets linked into `$HOME`; the files at the repo root (`README.md`, `Brewfile`, `install.sh`, `environment_ide.yml`) are not linked.

- Link everything: `stow --no-folding -t ~ fish wezterm zellij starship alacritty`. `install.sh` runs this for the chosen subset.
- Link or unlink one package: `stow --no-folding -t ~ zellij` / `stow -D -t ~ zellij`.
- `--no-folding` links individual files, never whole directories, so apps can write their own state next to the config without it landing in the repo.
- Stow refuses to overwrite a real file. If it reports a conflict, move the existing file away and re-run.
- After linking, edit the file in `~/.config/...` as usual; it is the repo file, so `git status` here shows the change.

## What the fish config changes

Everything `fish/.config/fish/config.fish` does, so nothing is a surprise. Each item is only active when its tool is installed. Keep this section in sync when you edit the config.

**Replaced commands** (use `command <name>` to run the original):

| command | now runs | notes |
| ------- | -------- | ----- |
| `ls` | `eza --icons --group-directories-first` | needs eza |
| `ll` | `eza -l --icons --git --group-directories-first` | needs eza; overrides fish's built-in `ll` |
| `cat` | `bat --paging=never` | needs bat |
| Ctrl+r | fuzzy history search | needs fzf; replaces fish's default history search |

**Added commands and keys** (nothing replaced):

| command | does | needs |
| ------- | ---- | ----- |
| `ma <env>` | `mamba activate <env>` | mamba (from miniforge) |
| `ms <pkg>` | `mamba search <pkg>` | mamba |
| `zj [name]` | attach to or create a zellij session named after the current git repo / folder (or `name`); one session per project, so `cd` into a project and run `zj`. Reattach later from anywhere the same way | zellij |
| `z <dir>` / `zi` | jump to a visited directory / interactive picker; plain `cd` is untouched | zoxide |
| Ctrl+t / Alt+c | fuzzy file picker / fuzzy `cd` into a subdirectory | fzf |

**Startup behavior:**

- **PATH:** adds `/opt/homebrew/bin`, `/opt/homebrew/sbin`, `/usr/local/bin`, Linuxbrew, `~/.local/bin` and `~/Documents/tools`, each only if the directory exists.
- **conda/mamba:** loads the first install found among miniforge (Homebrew), `~/miniforge3`, `~/miniconda3`, including the `conda`/`mamba` shell functions. This is what makes `conda activate` and the `(base)` prompt work.
- **Prompt:** starship.
- **No automatic zellij.** A new terminal is a plain fish shell; start zellij yourself with `zj` (below).
- **`~/.config/fish/local.fish`:** sourced if present, for per-machine settings (untracked).

## Adding a tool or config

- Installed a new CLI tool? Add it to `Brewfile` with a one-line comment, so it's never forgotten.
- New config: `mkdir -p <tool>/.config/<tool>`, put the file there, add `<tool>` to `PACKAGES` in `install.sh`, run `stow --no-folding -t ~ <tool>`.

## Tools

| tool | description |
| ---- | ----------- |
| [starship](https://starship.rs) | prompt |
| [zellij](https://zellij.dev) | terminal multiplexer |
| [zoxide](https://github.com/ajeetdsouza/zoxide) | smart cd (`z`, `zi`) |
| [fzf](https://github.com/junegunn/fzf) | fuzzy finder (Ctrl+r / Ctrl+t / Alt+c) |
| [eza](https://github.com/eza-community/eza) | ls replacement |
| [bat](https://github.com/sharkdp/bat) | cat clone |
| [fd](https://github.com/sharkdp/fd) | find alternative |
| [ripgrep](https://github.com/BurntSushi/ripgrep) | grep alternative |
| [btop](https://github.com/aristocratos/btop) | resource monitor |
| [gdu](https://github.com/dundee/gdu) | disk usage analyzer (command is `gdu-go` on macOS, to avoid a clash with coreutils) |
| [glow](https://github.com/charmbracelet/glow) | markdown reader |
| [lazygit](https://github.com/jesseduffield/lazygit) | git TUI |
| [lazydocker](https://github.com/jesseduffield/lazydocker) | docker TUI |
| [fisher](https://github.com/jorgebucaran/fisher) | fish plugin manager |
| [delta](https://github.com/dandavison/delta) | syntax-highlighted git diffs (see below) |
| [gh](https://cli.github.com) + [gh-dash](https://github.com/dlvhdr/gh-dash) | GitHub CLI and a PR/issue dashboard (`gh dash`) |
| [jq](https://github.com/jqlang/jq) / [jless](https://github.com/PaulJuliusMartinez/jless) | process / browse JSON |
| [csvlens](https://github.com/YS-L/csvlens) / [visidata](https://github.com/saulpw/visidata) | view CSV/TSV (and Parquet in visidata) |
| [hyperfine](https://github.com/sharkdp/hyperfine) | command benchmarking |
| [topgrade](https://github.com/topgrade-rs/topgrade) | upgrade brew, conda, pip and more in one command |

### Setting up delta

Installing delta does nothing until git uses it. Add this to `~/.gitconfig` (not tracked here, since it holds your identity):

```ini
[core]
    pager = delta
[interactive]
    diffFilter = delta --color-only
[delta]
    navigate = true
    side-by-side = true
[merge]
    conflictstyle = zdiff3
```
