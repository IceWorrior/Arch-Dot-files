# Midnight Lavender — Waybar theme

A calm, dark-lavender Waybar with a **fully transparent bar background** and separate floating pills for each module.

## Install

1. Back up your current config:
   ```bash
   cp -r ~/.config/waybar ~/.config/waybar.backup
   ```
2. Copy `config.jsonc`, `style.css`, and the `scripts` directory into `~/.config/waybar/`.
3. Make scripts executable:
   ```bash
   chmod +x ~/.config/waybar/scripts/*.sh
   ```
4. Install a Nerd Font (recommended: JetBrainsMono Nerd Font), then restart Waybar:
   ```bash
   pkill waybar
   waybar
   ```

If you use a Hyprland autostart entry, restart it there instead of launching a second instance.

## Modules

- Workspaces and active window: native Waybar Hyprland modules.
- Clock: native calendar tooltip, 12-hour display.
- Memory: custom script reads `/proc/meminfo`; no extra package required.
- Temperature: custom script reads `k10temp` / `coretemp`, then falls back to thermal zones.
- Network, audio, battery, tray: native Waybar modules.

## Optional dependencies

- `JetBrainsMono Nerd Font` for the icons and typography.
- `pavucontrol` for the left-click audio mixer action. Remove `on-click` from `pulseaudio` if you do not use it.
- Network display uses Waybar's native network module; it does not need `nmcli`.

## Notes

- The root Waybar window is transparent. Only module pills have translucent backgrounds.
- The battery module will naturally be absent on desktops without a battery.
- If your CPU temperature displays `--°C`, your kernel may expose a different sensor name or restrict sensor access. The rest of the bar continues working.
- If `hyprland/workspaces` is unavailable, check that your Waybar build includes Hyprland support (`waybar -v`).
