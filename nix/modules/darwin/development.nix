{ pkgs, ... }:

{
  environment = {
    systemPackages = with pkgs; [
      cmakeCurses
      ninja
      pkg-config
      pkgconf
      uv
    ];
    # Otherwise pkgconf drops the Nix store path for its own library.
    variables.PKG_CONFIG_SYSTEM_LIBRARY_PATH = "/usr/lib";
  };
}
