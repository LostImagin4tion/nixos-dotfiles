{ pkgs, ... }:

{
  users.users.lostimagination = {
    isNormalUser = true;
    description = "lostimagination";
    extraGroups = [
      "networkmanager"
      "wheel"
      "video"
      "input"
    ];

    shell = pkgs.fish;

    packages = with pkgs; [
      google-chrome
      telegram-desktop
      obsidian
      discord
      dotter
      vscode
    ];
  };
}
