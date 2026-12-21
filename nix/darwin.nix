{ config, lib, pkgs, ... }:

{
  nixpkgs.hostPlatform = "aarch64-darwin";
  nixpkgs.config.allowUnfreePredicate =
    pkg: lib.getName pkg == "vscode";

  # Set to false if Determinate manages the Nix daemon.
  nix.enable = true;
  nix.settings = lib.mkIf config.nix.enable {
    experimental-features = [ "nix-command" "flakes" ];
  };

  environment.systemPackages = with pkgs; [
    dotter
    git
    fishPlugins.plugin-git
    starship
    ghostty-bin
    vscode
  ];

  programs.fish = {
    enable = true;
    interactiveShellInit = "__git.init";
  };
  environment.shells = [ pkgs.fish ];

  # Keep the initial compatibility level when updating nix-darwin.
  system.stateVersion = 7;
}
