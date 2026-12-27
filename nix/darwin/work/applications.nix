{ config, lib, pkgs, casks, spotify-dmg, ... }:

let
  applications = "/Applications/NixApps";

  # Skip the casks' CLI wrappers and Microsoft AutoUpdate.
  bundles = lib.mapAttrs (path: pkg: "${pkg}/${path}") {
    "Applications/Microsoft Excel.app" = casks.microsoft-excel;
    "Applications/Microsoft PowerPoint.app" = casks.microsoft-powerpoint;
    "Applications/Microsoft Word.app" = casks.microsoft-word;
    "Applications/Telegram.app" = casks.telegram;
    "Applications/Zen.app" = casks.zen;
  };

  # Use the same bundles as the Dock, including VS Code's own CLI script.
  appCommand = name: executable: lib.hiPrio (pkgs.writeShellScriptBin name ''
    exec "${applications}/${executable}" "$@"
  '');
  desktopCommand = name: app: appCommand name "${app}.app/Contents/MacOS/${app}";

  # Keep the upstream launcher and flags, pointing at the installed bundle.
  chrome = pkgs.google-chrome.overrideAttrs (old: {
    postInstall = old.postInstall + ''
      substituteInPlace "$out/bin/google-chrome-stable" \
        --replace-fail "$out/Applications/" "${applications}/"
    '';
  });
in
{
  # nix-darwin hardcodes this directory in both the permission check and rsync.
  system.systemBuilderArgs.activationScript =
    let
      script = config.system.activationScripts.script.text;
      paths = [ "/Applications/Nix Apps" "/Applications/Nix\\ Apps" ];
    in
    assert lib.all (path: lib.hasInfix path script) paths;
    builtins.replaceStrings paths [ applications applications ] script;

  programs.mas = {
    enable = config.system.primaryUser != null;
    update = false;
    packages.PDFgear = 6469021132;
  };

  environment.systemPackages = with pkgs; [
    android-studio.unwrapped
    casks.betterdisplay
    casks.bruno
    casks.dbeaver-community
    casks.obs
    casks.podman-desktop
    ghostty-bin
    chrome
    podman
    podman-compose
    vscode

    (desktopCommand "betterdisplay" "BetterDisplay")
    (desktopCommand "bruno" "Bruno")
    (appCommand "code" "Visual Studio Code.app/Contents/Resources/app/bin/code")
    (desktopCommand "dbeaver-community" "DBeaver")
    (appCommand "ghostty" "Ghostty.app/Contents/MacOS/ghostty")
    (desktopCommand "obs" "OBS")
    (desktopCommand "podman-desktop" "Podman Desktop")
    (appCommand "studio" "Android Studio.app/Contents/MacOS/studio")
    (linkFarm "mac-apps" bundles)
    # Preserve the vendor signatures on both app bundles.
    (spotify.overrideAttrs {
      # Use Spotify's own download instead of the Wayback Machine snapshot.
      src = builtins.path { path = spotify-dmg.outPath; name = "SpotifyARM64.dmg"; };
      version = "latest";
      dontFixup = true;
    })
    (zoom-us.overrideAttrs { dontFixup = true; })
  ];
}
