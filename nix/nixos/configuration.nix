{ ... }:

{
  imports = [
    modules/boot.nix
    modules/environment.nix
    modules/fonts.nix
    modules/hardware-configuration.nix
    modules/jupyterhub.nix
    modules/keyboard.nix
    modules/locale.nix
    modules/nvidia.nix
    modules/programs.nix
    modules/services.nix
    modules/system-packages.nix
    modules/users.nix
  ];

  nixpkgs.config.allowUnfree = true;
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Additional local accounts, each with one or more SSH public keys.
  workstation.jupyterGuests = {
    esparshina = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPzq9uQX8Y+GsO0jLk6Zp39itzQuUJoDe9UBE4woKqQJ esparshina@esparshina-Mac"
    ];
  };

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
    hostName = "nixos-lostimagination";
    networkmanager.enable = true;
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.11";
}
