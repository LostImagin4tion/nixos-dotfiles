{ config, pkgs, ... }:

{
  imports = [
    <home-manager/nixos>

    modules/boot.nix
    modules/environment.nix
    modules/fonts.nix
    modules/hardware-configuration.nix
    modules/locale.nix
    modules/programs.nix
    modules/services.nix
    modules/system-packages.nix
    modules/users.nix
  ];

  nixpkgs.config.allowUnfree = true;

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [
      pkgs.xdg-desktop-portal-gtk
      pkgs.xdg-desktop-portal-wlr
      pkgs.xdg-desktop-portal-hyprland
    ];
  };

  hardware = {
    bluetooth.enable = true;

    graphics.enable = true;
    nvidia.modesetting.enable = true;
  };

  security = {
    rtkit.enable = true;  
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

  networking = {
    hostName = "nixos-lostimagin4tion";
    networkmanager.enable = true;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
