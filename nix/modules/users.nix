{ pkgs, ... }:

{
  users.users.lostimagin4tion = {
    isNormalUser = true;
    description = "lostimagin4tion";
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
