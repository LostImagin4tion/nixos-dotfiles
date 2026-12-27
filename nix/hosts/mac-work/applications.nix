{ config, lib, pkgs, casks, ... }:

let
  applications = config.workstation.appsDirectory;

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
  environment.systemPackages = with pkgs; [
    casks.betterdisplay
    casks.bruno
    casks.dbeaver-community
    casks.obs
    casks.podman-desktop
    chrome

    (desktopCommand "betterdisplay" "BetterDisplay")
    (desktopCommand "bruno" "Bruno")
    (appCommand "code" "Visual Studio Code.app/Contents/Resources/app/bin/code")
    (desktopCommand "dbeaver-community" "DBeaver")
    (appCommand "ghostty" "Ghostty.app/Contents/MacOS/ghostty")
    (desktopCommand "obs" "OBS")
    (desktopCommand "podman-desktop" "Podman Desktop")
    (appCommand "studio" "Android Studio.app/Contents/MacOS/studio")
  ];
}
