{ config, pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    # libs
    librsvg

    # utils
    neofetch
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
    pavucontrol
    brightnessctl

    # apps
    kitty
    waybar
    rofi-wayland
    hyprpaper
    starship
    wlogout

    (python311.withPackages (ps: with ps; [
      requests
    ]))
  ];
}
