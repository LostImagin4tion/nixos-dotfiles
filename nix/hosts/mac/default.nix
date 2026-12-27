{ pkgs, ... }:

{
  imports = [
    ./applications.nix
    ./development.nix
  ];

  environment.systemPackages = with pkgs; [
    gh
    gnupg
    just
    nss_latest.tools
    rclone
    zstd
  ];

  # Keep the initial compatibility level when updating nix-darwin.
  system.stateVersion = 7;
}
