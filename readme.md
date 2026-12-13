# omarchy dotfiles

  Personal dotfiles and configuration for my personal/work workstation, running Omarchy 4 (Quattro).

  ## What's inside

  - `hypr/` - Hyprland config (Lua), copied from `~/.config/hypr/`
    - `bindings.lua` - ALT-based binds (launchers, HJKL focus, workspaces, ALT+D push-to-talk dictation), with conflicting SUPER defaults unbound
    - `monitors.lua` - laptop + two 1080p externals
    - `looknfeel.lua` - no gaps, borders, blur, or animations
    - `input.lua` - keyboard repeat, compose on caps, touchpad scroll
    - `hyprsunset.conf`, `xdph.conf` - night light and screen-share portal
  - `omarchy/shell.json` - Current Omarchy top bar layout and idle timers (copied from `~/.config/omarchy/`), including the custom `sid.agents` usage widget
  - `omarchy/plugins/sid.agents/` - Complete local agents widget, including QML, manifest, and icons; displays Claude Code, Codex, and Fireworks usage
  - `mimeapps.list` - default apps (Firefox as browser)
  - `git/config` - Git config

  Pre-Quattro configs (Hyprland `.conf`, waybar, swayosd) live in the git history before the Quattro upgrade commit.

 ## What you can do
  - If you're a nerd, and want to see how I live my life... You can clone this repo and play with it I guess...
  - Feel free to tweak it if you want. Shoot, you can even fix my ugly configs if you want.

## Restore the agents usage widget

On an Omarchy machine with Quickshell and the bundled
`omarchy-agent-usage-update` collectors installed, run these commands from
this repository:

```bash
mkdir -p ~/.config/omarchy/plugins
cp -a omarchy/plugins/sid.agents ~/.config/omarchy/plugins/
cp -a omarchy/shell.json ~/.config/omarchy/shell.json
```

Back up an existing `shell.json` before replacing it. The saved layout also
references the Spotify, AirPlay, and Proton VPN plugins; install those separately
if restoring the entire layout. To add only the agents widget to an existing
layout, copy its plugin directory and run:

```bash
omarchy bar put sid.agents --section center
```

Install Codex through Omarchy and sign in on the new machine to populate its
usage. The widget uses Omarchy's installed collectors rather than a custom
collector script. Credentials, session history, and generated usage records are
not stored in this repository. The shell normally reloads config and plugins
automatically; if needed, run `omarchy-shell shell reloadPlugins`.
