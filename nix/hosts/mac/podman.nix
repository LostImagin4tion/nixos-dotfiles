{ lib, pkgs, casks, ... }:

let
  user = "lostimagin4tion";

  # nixpkgs doesn't build this helper. Take the signed binary from Red Hat's
  # installer, which Podman Desktop bundles.
  assets = "Podman Desktop.app/Contents/Resources/extensions/podman/packages/extension/assets";
  macHelper = pkgs.runCommand "podman-mac-helper" {
    nativeBuildInputs = with pkgs; [ cpio xar ];
  } ''
    xar -xf "${casks.podman-desktop}/Applications/${assets}"/podman-installer-macos-*.pkg
    gunzip -c podman.pkg/Payload | cpio -id '*/bin/podman-mac-helper'
    install -Dm755 podman/bin/podman-mac-helper "$out/bin/podman-mac-helper"
  '';
  label = "com.github.containers.podman.helper-${user}";
in
{
  # Podman asks this service to point /var/run/docker.sock at its machine.
  # Keep the upstream label so activation replaces a manually installed helper.
  # nix-darwin's typed launchd options don't support SockPathOwner.
  environment.launchDaemons."${label}.plist".text = lib.generators.toPlist { escape = true; } {
    Label = label;
    ProgramArguments = [
      "${macHelper}/bin/podman-mac-helper"
      "service"
      "/Users/${user}/.local/share/containers/podman/machine/podman.sock"
    ];
    UserName = "root";
    inetdCompatibility.Wait = false;
    Sockets.Listeners = {
      SockFamily = "Unix";
      SockPathName = "/private/var/run/podman-helper-${user}.socket";
      SockPathOwner = 501;
      SockPathMode = 384; # 0600
      SockType = "stream";
    };
  };
}
