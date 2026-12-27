{ config, lib, pkgs, ... }:

{
  programs = {
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
      portalPackage = pkgs.xdg-desktop-portal-hyprland;
    };
    hyprlock.enable = true;
    nm-applet.enable = true;
  };

  services = {
    hypridle.enable = true;
    blueman.enable = true;
    gnome.gnome-keyring.enable = true;
  };

  # UWSM imports HYPRLAND_INSTANCE_SIGNATURE before graphical-session.target.
  # Use the packaged units so they stop along with the graphical session.
  systemd.packages = with pkgs; [ waybar swaynotificationcenter hyprpaper ];
  systemd.user.services = lib.genAttrs [
    "waybar"
    "swaync"
    "hyprpaper"
    "hypridle"
  ] (name: {
    wantedBy = lib.optional (name != "hypridle") "graphical-session.target";
    unitConfig.ConditionEnvironment = [
      "XDG_CURRENT_DESKTOP=Hyprland"
      "HYPRLAND_INSTANCE_SIGNATURE"
    ];
    # Waybar actions and the weather script need the session PATH.
    enableDefaultPath = name == "hypridle";
  });

  environment = {
    # hyprland.lua grants this executable access to screen capture.
    sessionVariables.HYPRLAND_PORTAL_BINARY =
      "${config.programs.hyprland.portalPackage}/libexec/xdg-desktop-portal-hyprland";

    systemPackages = with pkgs; [
      # Panel, launcher, wallpaper and power menu
      waybar
      rofi
      hyprpaper
      wlogout
      swaynotificationcenter
      libnotify
      font-awesome
      (python3.withPackages (ps: [ ps.requests ])) # Waybar weather script

      # Screenshots, sound and brightness
      hyprshot
      pamixer
      pavucontrol
      playerctl
      brightnessctl
      nwg-look
    ];
  };
}
