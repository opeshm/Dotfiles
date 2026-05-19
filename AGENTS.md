# AGENTS.md

## Repo Shape
- This is a GNU Stow dotfiles repo; config package directories mirror `$HOME` paths (for example `hyprland/.config/hypr/...`). `scripts/` is operational and is not a stow package.
- The README's all-packages stow command intentionally omits `kitty/` and `nvim`; only add them to install commands if explicitly requested.
- `nvim` is external: `scripts/bootstrap-nvim.sh` clones/updates `${XDG_CONFIG_HOME:-$HOME/.config}/nvim` from `git@gitlab.com:opeshm/dotfiles-nvim-config.git`.
- `.gitmodules` is empty; external dependencies are cloned/updated by scripts, not submodules.

## Setup Commands
- Bootstrap shell dependencies with `./scripts/bootstrap-bash-it.sh` and `./scripts/bootstrap-bash-utils.sh`; both support `*_REPO_URL`, `*_DIR`, and `*_REF` env overrides.
- Bootstrap Neovim config with `./scripts/bootstrap-nvim.sh`; use `NVIM_CONFIG_REPO_URL`, `NVIM_CONFIG_DIR`, or `NVIM_CONFIG_REF` to override/pin.
- Stow all documented packages with `stow --target="$HOME" alacritty bashrc conky hyprland i3 nitrogen picom polybar rofi stalonetray tmux wm-startup xmobar xmonad`.
- Unstow with `stow -D --target="$HOME" alacritty bashrc conky hyprland i3 nitrogen picom polybar rofi stalonetray tmux wm-startup xmobar xmonad`.

## Verification
- There is no CI, package manifest, central test runner, or formatter config in this repo.
- For shell edits, run focused syntax checks such as `bash -n scripts/bootstrap-bash-it.sh scripts/bootstrap-bash-utils.sh scripts/bootstrap-nvim.sh` and include any changed shell scripts.
- For XMonad edits, `xmonad --recompile` is the meaningful check, but it depends on the config being installed under `~/.config/xmonad` and local Haskell/XMonad packages.

## Config Entrypoints
- Hyprland entrypoint is `hyprland/.config/hypr/hyprland.conf`; it sources the split `hyprland-*.conf` files and then `UserConfigs/**.conf` for local overrides.
- Hyprland autostart runs `/usr/lib/pam_kwallet_init`, `nm-applet`, `systemctl --user start hyprpolkitagent`, `waybar & hyprpaper`, `swaync`, and `$HOME/.config/hypr/startup.sh`.
- XMonad entrypoint is `xmonad/.config/xmonad/xmonad.hs`; startup also sources `~/.config/wm-startup.sh` after launching `picom`, `nitrogen`, `nm-applet`, and `volumeicon`.
- X11 startup logic in `wm-startup/.config/wm-startup.sh` is hostname-specific (`nzxt`, `asusarch`, `archalpha`).
- For `nzxt`: currently references stale `~/.config/polybar-nzxt/launch.sh` (should be `polybar/.config/polybar/docky-nzxtarch/...`).

## Gotchas
- Several files still contain machine-specific `/home/opes`, hostname, monitor, and network-interface assumptions; see `TODO.md` before cleanup.
- On WSL: locale warning `setlocale: LC_ALL: cannot change locale` - fix with `sudo dpkg-reconfigure locales`.
- Do not delete tracked backup/build-looking XMonad files like `xmonad.hs.fullbak`, `xmonad.hs.custombak`, or `lib/Colors/Aci.o` unless explicitly asked.
- Preserve executable bits and shebang behavior when changing scripts; existing scripts are a mix of `#!/usr/bin/env bash` and `#!/bin/bash`.
- `polybar/.config/polybar/launch.sh` is legacy/fragile: it uses `ls` in command substitution, references many themes absent from this repo, and prints help via `cat`; prefer the per-host `docky-*/*launch.sh` files when changing startup behavior.
