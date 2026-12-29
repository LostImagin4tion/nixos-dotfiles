{ ... }:

{
  imports = [
    ./environment.nix
    ./fonts.nix
    ./hyprland.nix
    ./jupyterhub.nix
    ./keyboard.nix
    ./locale.nix
    ./programs.nix
    ./services.nix
    ./system-packages.nix
    ./users.nix
    ./zen.nix
  ];

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
  };

  hardware.bluetooth.enable = true;
  networking.networkmanager.enable = true;
  security.rtkit.enable = true;

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };
}
