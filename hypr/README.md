# Hyprland

In SDDM, choose **Hyprland (uwsm-managed)**. The [main config](hyprland.lua)
loads the [appearance](modules/appearance.lua) and [key bindings](modules/bindings.lua).
Session packages and services are described in [hyprland.nix](../nix/modules/nixos/hyprland.nix).

## Keyboard

The table lists physical keys. [keyd](../nix/modules/nixos/keyboard.nix)
remaps them in every Linux session. The Alt key next to the space bar acts as Ctrl, Win acts
as Alt, and holding Caps Lock acts as Super. A short press of Caps Lock toggles caps lock.

| Keys | Action |
| --- | --- |
| Alt + C / V | Copy / paste. Ctrl + C interrupts a command in the terminal |
| Alt + ← / → or ↑ / ↓ | Start / end of the line or document |
| Win + ← / → or Backspace / Delete | Move by a word or delete it |
| Alt + Space or Win + Shift | Switch between US and RU |
| Alt + Tab, add Shift to go backwards | Switch windows |
| Win + Space or Caps Lock + Space | Open Rofi |
| Caps Lock + T / E | Open Ghostty / Dolphin |
| Caps Lock + arrows | Move focus |
| Caps Lock + 1…0 / S | Go to workspace 1…10 / toggle the special workspace. Add Shift to move the window there |
| Caps Lock + V / P / J | Floating window / pseudotiling / toggle split direction |
| Ctrl + F9 / F10 / F11 | Screenshot of the screen / window / region |
| Ctrl + Shift + Q | Lock the screen |
| Caps Lock + C / M | Close the window / end the session |

In KDE, assign layout switching to Alt + Shift. To disable the remapping temporarily,
run `sudo systemctl stop keyd`. To restore it, run `sudo systemctl start keyd`.

## Check the session

```sh
Hyprland --verify-config -c "$HOME/.config/hypr/hyprland.lua"
hyprctl configerrors
hyprctl monitors all
systemctl --user status waybar swaync hyprpaper hypridle
```

[Idle timers](hypridle.conf) · [Lock screen](hyprlock.conf) · [Wallpaper](hyprpaper.conf)
