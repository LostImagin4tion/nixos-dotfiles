{ ... }:

let
  # Pin Home Manager from release-26.11 alongside the NixOS 26.11 channel.
  homeManager = builtins.fetchTarball {
    url = "https://github.com/nix-community/home-manager/archive/9119e111003c5f7bacaf5c51e554f93d8c32f1f1.tar.gz";
    sha256 = "sha256-vJwVuPSAgaguvZVio39P/dAYZvXuGq5iHJxAwUh1TF8=";
  };
in
{
  imports = [
    (homeManager + "/nixos")

    modules/boot.nix
    modules/environment.nix
    modules/fonts.nix
    modules/hardware-configuration.nix
    modules/locale.nix
    modules/nvidia.nix
    modules/programs.nix
    modules/services.nix
    modules/system-packages.nix
    modules/users.nix
  ];

  nixpkgs.config.allowUnfree = true;

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
  };

  hardware = {
    bluetooth.enable = true;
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
