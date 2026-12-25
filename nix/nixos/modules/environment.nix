{ config, ... }:

{
  # Let UWSM and Plasma set the desktop and session type at login.
  environment.sessionVariables = {
    MOZ_ENABLE_WAYLAND = "1";
    NIXOS_OZONE_WL = "1";
    HYPRLAND_PORTAL_BINARY = "${config.programs.hyprland.portalPackage}/libexec/xdg-desktop-portal-hyprland";
  };
}
