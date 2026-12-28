# NixOS configuration audit

## Still to check

- **Hyprland on the workstation.** In the `Hyprland (uwsm-managed)` session, check
  that the MSI monitor runs at 3840×2160 and 120 Hz with a scale of 5/3,
  and that Waybar, SwayNC, Hyprpaper and Hypridle start automatically.
  Check sound, Bluetooth and waking from sleep. [Commands for checking the session](../../../hypr/README.md#check-the-session).
- **Monitor brightness.** Before adding a control to Waybar, check brightness
  control over DDC/CI. The monitor is connected to the NVIDIA card, while the backlight
  devices available with [`acpi_backlight=video`](boot.nix)
  belong to Intel.
