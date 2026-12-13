# Omarchy dotfiles

Personal configuration for my work and personal workstation, running Omarchy 4
(Quattro). This repo preserves my desktop customizations so I can restore them
on another machine. Files are copies of the live configuration, not symlinks.

## What's inside

| Repository path | Installed location | Customization |
| --- | --- | --- |
| `hypr/hyprland.lua` | `~/.config/hypr/hyprland.lua` | Loads Omarchy defaults followed by personal overrides |
| `hypr/bindings.lua` | `~/.config/hypr/bindings.lua` | ALT shortcuts, HJKL focus, numbered workspaces, push-to-talk; custom bindings take priority over stock aliases |
| `hypr/monitors.lua` | `~/.config/hypr/monitors.lua` | Laptop and two 1080p external displays, scaling, fallback monitor settings |
| `hypr/input.lua` | `~/.config/hypr/input.lua` | US keyboard, Compose on Caps Lock, key repeat, Num Lock, touchpad scrolling |
| `hypr/looknfeel.lua` | `~/.config/hypr/looknfeel.lua` | No window gaps, borders, blur, or animations |
| `hypr/autostart.lua` | `~/.config/hypr/autostart.lua` | Place for additional startup applications |
| `hypr/hyprsunset.conf` | `~/.config/hypr/hyprsunset.conf` | Night-light configuration, neutral by default |
| `hypr/xdph.conf` | `~/.config/hypr/xdph.conf` | Screen-sharing portal and picker settings |
| `hypr/.luarc.json` | `~/.config/hypr/.luarc.json` | Lua editor stubs and Hyprland globals |
| `omarchy/shell.json` | `~/.config/omarchy/shell.json` | Top bar layout, widgets, and idle timers |
| `omarchy/plugins/sid.agents/` | `~/.config/omarchy/plugins/sid.agents/` | Custom Claude Code, Codex, and Fireworks usage widget |
| `mimeapps.list` | `~/.config/mimeapps.list` | Default application associations, including Firefox |
| `git/config` | `~/.config/git/config` | Git identity, aliases, and preferences |

Pre-Quattro configs (Hyprland `.conf`, Waybar, and SwayOSD) remain in the Git
history before the Quattro migration.

## Personal hotkeys

| Shortcut | Action |
| --- | --- |
| `ALT+Q` | Close window |
| `ALT+T` | Terminal |
| `ALT+S` | Omarchy menu |
| `ALT+W` | Firefox |
| `ALT+F` | File manager (Nautilus) |
| `ALT+O` | Obsidian |
| `ALT+M` | Spotify panel |
| `ALT+Escape` | Lock system |
| Hold `ALT+D` | Record dictation; release to transcribe |
| `ALT+I` | Toggle floating and center window |
| `ALT+H/J/K/L` | Focus left/right/up/down |
| `ALT+1` through `ALT+0` | Switch to workspace 1 through 10 |
| `ALT+SHIFT+1` through `ALT+SHIFT+0` | Move window to workspace 1 through 10 |

Personal shortcuts use `o.rebind` so a stock binding on the same chord is
removed first. Stock aliases for these actions are explicitly unbound in the
user config. The ALT+D press/release pair and stock ALT+Tab switch/raise pair
are intentional. Private-browser, file-manager-in-current-directory, and
silent workspace-move shortcuts are separate actions and remain available.
Other stock shortcuts stay enabled. Inspect the effective configuration with:

```bash
omarchy menu keybindings --print
```

## Restore on a new machine

Install Omarchy and the applications used by the bindings first, including
Firefox, Nautilus, Obsidian, and Voxtype. Back up existing configuration and
review monitor names, scaling, Git identity, and application paths before
copying. From this repository, restore the files you want:

```bash
mkdir -p ~/.config/hypr ~/.config/omarchy/plugins ~/.config/git
cp -a hypr/. ~/.config/hypr/
cp -a omarchy/plugins/sid.agents ~/.config/omarchy/plugins/
cp -a omarchy/shell.json ~/.config/omarchy/shell.json
cp -a mimeapps.list ~/.config/mimeapps.list
cp -a git/config ~/.config/git/config
hyprctl reload
hyprctl configerrors
```

The saved bar also references Spotify, AirPlay, and Proton VPN plugins; install
those separately when restoring the full layout. The agents widget requires
Quickshell and Omarchy's bundled `omarchy-agent-usage-update` collectors.
Install Codex through Omarchy and sign in on the new machine to populate usage.
Credentials, session history, and generated usage records are not included.

To install only the agents widget without replacing an existing bar layout:

```bash
mkdir -p ~/.config/omarchy/plugins
cp -a omarchy/plugins/sid.agents ~/.config/omarchy/plugins/
omarchy bar put sid.agents --section center
```

The shell normally reloads its config and plugins automatically. If needed,
run `omarchy-shell shell reloadPlugins`. The night-light and screen-sharing
portal `.conf` files belong to separate processes; `hyprctl` does not validate
or apply them. Night-light changes apply with `omarchy restart hyprsunset`;
portal changes apply when the portal restarts or at the next login.

## Keeping the backup current

Edit user-owned files under `~/.config/`, verify the desktop still works, then
copy the changed files into the matching paths here and review `git diff`
before committing. Keep package-owned files under `/usr/share/omarchy/`
unchanged so Omarchy updates can continue to supply defaults.
