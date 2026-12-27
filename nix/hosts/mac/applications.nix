{ pkgs, casks, ... }:

let
  # Valve ships a tarball inside a ZIP. Ignore AppleDouble metadata.
  steam = casks.steam.overrideAttrs {
    unpackPhase = ''
      unzip -p "$src" SteamMacBootstrapper.tar.gz | tar --exclude='._*' -xzf -
    '';
  };
in
{
  workstation.macApps = {
    Steam = "${steam}/Applications/Steam.app";
    Xcode = pkgs.darwin.xcode_27_2;
  };

  programs.mas = {
    enable = true;
    user = "lostimagin4tion";
  };

  environment.systemPackages = with pkgs; [
    betterdisplay
    bruno
    chatgpt
    claude-code
    codex
    google-chrome
    podman-desktop
    vulkan-caps-viewer
  ];
}
