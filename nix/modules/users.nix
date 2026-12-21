{ pkgs, ... }:

{
  users.users.lostimagination = {
    isNormalUser = true;
    description = "lostimagination";
    extraGroups = [ "networkmanager" "wheel" "video" "input" ];

    shell = pkgs.zsh;

    packages = with pkgs; [
      google-chrome
      telegram-desktop
      obsidian
      discord
      vscode
    ];
  };
}
