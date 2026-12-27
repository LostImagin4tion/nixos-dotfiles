{ config, lib, pkgs, ... }:

{
  imports = [
    ./applications.nix
    ./development.nix
  ];

  nixpkgs = {
    hostPlatform = "aarch64-darwin";
    config.allowUnfree = true;
  };
  nix.settings = lib.mkIf config.nix.enable {
    experimental-features = [ "nix-command" "flakes" ];
  };

  fonts.packages = [ pkgs.nerd-fonts.roboto-mono ];

  programs = {
    zsh.enable = false;
    fish = {
      enable = true;
      interactiveShellInit = "__git.init";
    };
  };

  environment = {
    shells = [ pkgs.fish ];
    systemPackages = with pkgs; [
      dotter
      git
      fishPlugins.plugin-git
      starship
      neovim
      ollama
      uv
    ];
  };

  launchd.user.agents.ollama = lib.mkIf (config.system.primaryUser != null) {
    serviceConfig = {
      ProgramArguments = [ "${pkgs.ollama}/bin/ollama" "serve" ];
      RunAtLoad = true;
      KeepAlive = true;
      EnvironmentVariables = {
        OLLAMA_FLASH_ATTENTION = "1";
        OLLAMA_KV_CACHE_TYPE = "q8_0";
      };
    };
  };

  security.pam.services.sudo_local.touchIdAuth = true;

  system.stateVersion = 7;
}
