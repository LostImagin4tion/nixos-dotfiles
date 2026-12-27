{ config, lib, pkgs, ... }:

{
  imports = [
    ./applications.nix
    ./development.nix
  ];

  environment.systemPackages = [ pkgs.ollama ];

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

  # Keep the initial compatibility level when updating nix-darwin.
  system.stateVersion = 7;
}
