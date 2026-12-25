{ lib, pkgs, ... }:

{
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

  services = {
    printing.enable = true;

    # === KDE ===
    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;

    # === Hyprland ===
    hypridle.enable = true;
    blueman.enable = true;
    gnome.gnome-keyring.enable = true;

    pulseaudio.enable = false;

    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    openssh = {
      enable = true;
      settings = {
        AuthenticationMethods = "publickey";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
      };
    };

    flatpak.enable = true;
  };
}
