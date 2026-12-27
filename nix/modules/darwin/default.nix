{ pkgs, ... }:

{
  imports = [
    ./applications.nix
    ./development.nix
  ];

  nixpkgs.hostPlatform = "aarch64-darwin";

  programs.zsh.enable = false;

  environment = {
    shells = [ pkgs.fish ];
    systemPackages = with pkgs; [ dotter git starship ];
  };

  security.pam.services.sudo_local.touchIdAuth = true;
}
