{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # libs
    librsvg

    # utils
    fastfetch
    killall
    zip
    unzip
    htop
    wget
    curl
    wl-clipboard
    nvtopPackages.full
    lshw

    # apps
    codex
    neovim
    stow

    # === hyprland ===
    # libs
    font-awesome
    libnotify

    # utils
    nwg-look
    swaynotificationcenter
    hyprshot
    pamixer
    pipewire.jack # Run JACK clients with pw-jack.
    playerctl
    pavucontrol
    brightnessctl

    # apps
    kitty
    waybar
    rofi
    hyprpaper
    wlogout

    (python311.withPackages (ps: with ps; [
      requests
    ]))
  ];
}
