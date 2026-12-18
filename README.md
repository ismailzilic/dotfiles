# dotfiles

Hyprland (Lua config) + Neovim + Zsh setup on AMD hardware. Dark-themed, minimal, vi-centric.

## Layout

Files are stored at the path they occupy under `$HOME` and deployed with GNU stow:

```sh
stow -R .config -t ~/.config
stow -R .local  -t ~/.local
```

`~/.local/bin` is prepended to `PATH` in two places, deliberately:

- `.config/hypr/modules/env.lua` — for the Hyprland session. Keybind commands and
  autostarted processes inherit Hyprland's environment, so this is what makes
  them resolve. Applies on `hyprctl reload`.
- `zsh/.zprofile` — for login shells, so the commands work in a terminal too.

Both are guarded against adding the entry twice.

## What's here

- **Zsh** (`zsh/`) — Zinit, fzf-tab, zoxide, pure prompt, vi mode
- **Hyprland** (`.config/hypr/`) — Lua modules, no gaps/animations/rounding
- **Neovim** (`.config/nvim/`) — lazy.nvim, LSP, DAP, Telescope, Treesitter
- **Kitty** (`.config/kitty/`) — ComicShannsMono Nerd Font
- **Tmux** (`.config/tmux/`) — Alt-Space prefix, vi keys
- **Rofi** (`.config/rofi/`) — theme only; the menus live in `.local/bin/`
- **Waybar** (`.config/waybar/`) — bar config; the modules live in `.local/bin/`
- **Dunst** (`.config/dunst/`) — Minimal notifications
- **EasyEffects** (`.config/easyeffects/`) — Voice noise reduction + music chain

## Scripts (`.local/bin/`)

Waybar status modules. Each prints one line and exits; every field degrades to
`?` rather than failing, so a missing sensor never blanks the bar.

| Command        | Output                                                          |
| -------------- | --------------------------------------------------------------- |
| `waybar-cpu`   | `CPU: 27% 50°C` — utilisation and k10temp package temperature   |
| `waybar-gpu`   | `GPU: 3% 54°C` — amdgpu utilisation and temperature             |
| `waybar-mem`   | `Mem: 23% 3.60 GiB` — memory in use (`MemTotal - MemAvailable`) |
| `waybar-audio` | `Spk: 45 Mic: 30` — default sink and source volume              |

Commands and menus:

| Command                                         | Purpose                                                            |
| ----------------------------------------------- | ------------------------------------------------------------------ |
| `volumectl {output\|input} {mute\|N%+\|N%-\|N}` | Adjust the default sink or source, then refresh waybar             |
| `menu-session`                                  | Rofi menu: shut down, restart, suspend, lock, log out              |
| `menu-power`                                    | Rofi menu: tuned power profiles                                    |
| `menu-audio`                                    | Rofi menu: pick the default output/input device, or set its volume |

`waybar-audio` is read-only and `volumectl` is write-only. Waybar runs the audio
module on `"interval": "once"` and redraws on `RTMIN+8`, which `volumectl` and
`menu-audio` send after a change.

`menu-audio` runs in three steps: `output`/`input`, then `set device`/`set volume`,
then the device list or a volume list. The volume prompt shows the current level,
or `muted`, and accepts a typed number and has a mute/unmute toggle.

## Keybinds (Hyprland)

- `Super + Q` — Kitty
- `Super + E` — Thunar
- `Super + F` — Rofi
- `Super + U` — Screenshot (Hyprshot)
- `Super + P` — Power profile menu
- `Super + SHIFT + P` — Session menu
- `Super + Shift + A` — Audio menu (device or volume)
- `Super + W` — Random wallpaper
- `Super + Shift + H/L` — Move workspace between monitors
- `Super + hjkl` — Focus pane

## Notes

- PipeWire + WirePlumber for audio (`wpctl`); `menu-audio` reads `pw-dump`
- AMD CPU/GPU monitoring — sensors are located by name/driver, not by index
- `menu-session` and `menu-audio` require `jq`
