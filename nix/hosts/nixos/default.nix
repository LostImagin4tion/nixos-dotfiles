{ ... }:

{
  imports = [
    ./boot.nix
    ./hardware-configuration.nix
    ./nvidia.nix
  ];

  networking.hostName = "nixos-lostimagination";

  # Additional local accounts, each with one or more SSH public keys.
  workstation.jupyterGuests = {
    esparshina = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIPzq9uQX8Y+GsO0jLk6Zp39itzQuUJoDe9UBE4woKqQJ esparshina@esparshina-Mac"
    ];
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "26.11";
}
