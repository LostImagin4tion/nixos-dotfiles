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
    openssh.authorizedKeys.keys = [
      "ssh-ed25519 AAAAC3NzaC1lZDI1NTE5AAAAIF08WaRi33AUe0RwP/4Wp/lrZJ8t/FHE/VzjQ4SV2mWP lostimagin4tion@macbook.local"
    ];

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
