{ config, lib, pkgs, casks, spotify-dmg, ... }:

let
  cfg = config.workstation;
in
{
  options.workstation = {
    appsDirectory = lib.mkOption {
      type = lib.types.str;
      default = "/Applications/NixApps";
      description = "Directory for the managed applications, without spaces in its path.";
    };
    macApps = lib.mkOption {
      type = lib.types.attrsOf lib.types.path;
      default = { };
      description = "Paths to app bundles that are installed without their CLI wrappers.";
    };
  };

  config = {
    # nix-darwin hardcodes this directory in both the permission check and rsync.
    system.systemBuilderArgs.activationScript =
      let
        script = config.system.activationScripts.script.text;
        paths = [ "/Applications/Nix Apps" "/Applications/Nix\\ Apps" ];
      in
      assert lib.all (path: lib.hasInfix path script) paths;
      builtins.replaceStrings paths (map (_: cfg.appsDirectory) paths) script;

    # Skip the casks' CLI wrappers and Microsoft AutoUpdate.
    workstation.macApps = lib.mapAttrs (app: cask: "${cask}/Applications/${app}.app") {
      Bruno = casks.bruno;
      "Microsoft Excel" = casks.microsoft-excel;
      "Microsoft PowerPoint" = casks.microsoft-powerpoint;
      "Microsoft Word" = casks.microsoft-word;
      "Podman Desktop" = casks.podman-desktop;
      Telegram = casks.telegram;
      Zen = casks.zen;
    };

    # Nix updates Zen, so turn off its own updater and the prompts at every start.
    system.defaults.CustomSystemPreferences."/Library/Preferences/app.zen-browser.zen" = {
      EnterprisePoliciesEnabled = true;
      DisableAppUpdate = true;
    };

    programs.mas = {
      enable = lib.mkDefault (config.system.primaryUser != null);
      update = false;
      packages.PDFgear = 6469021132;
    };

    environment.systemPackages = with pkgs; [
      android-studio.unwrapped
      betterdisplay
      chatgpt
      ghostty-bin
      podman
      podman-compose
      vscode

      (linkFarm "mac-apps" (
        lib.mapAttrs' (app: lib.nameValuePair "Applications/${app}.app") cfg.macApps
      ))
      # Preserve the vendor signatures on both app bundles.
      (spotify.overrideAttrs {
        # Use Spotify's own download instead of the Wayback Machine snapshot.
        src = builtins.path { path = spotify-dmg.outPath; name = "SpotifyARM64.dmg"; };
        version = "latest";
        dontFixup = true;
      })
      (zoom-us.overrideAttrs { dontFixup = true; })
    ];
  };
}
