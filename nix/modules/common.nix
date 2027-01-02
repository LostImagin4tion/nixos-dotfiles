# Shared by NixOS and both Macs.
{ config, lib, pkgs, ... }:

{
  nixpkgs.config.allowUnfree = true;
  nix.settings = lib.mkIf config.nix.enable {
    experimental-features = [ "nix-command" "flakes" ];
  };

  fonts.packages = [ pkgs.nerd-fonts.roboto-mono ];

  programs.fish = {
    enable = true;
    # plugin-git's startup hook only looks for Fisher's user-local files.
    interactiveShellInit = "__git.init";
  };

  environment.systemPackages = with pkgs; [
    fishPlugins.plugin-git
    neovim
    yt-dlp
  ];
}
