{ config, pkgs, ... }:

{
  users.users.lostimagin4tion = {
    isNormalUser = true;
    description = "lostimagin4tion";
    extraGroups = [ "networkmanager" "wheel" "video" "input" ];

    shell = pkgs.zsh;
  };

  home-manager = {
    useGlobalPkgs = true;

    users.lostimagin4tion = { pkgs, ...}: {
      home = { 
        packages = with pkgs; [
          google-chrome
          telegram-desktop
          obsidian
          discord
          vscode
        ];

        stateVersion = "25.05";
      };
    };
  };
}
