{ pkgs, ... }:

{
  programs = {
    starship.enable = true;

    gdk-pixbuf.modulePackages = [ pkgs.librsvg ];

    git = {
      enable = true;
      config.init.defaultBranch = "main";
    };

    amnezia-vpn = {
      enable = true;

      # Remove the trailing literal \n from the gateway keys (NixOS/nixpkgs#474746).
      package = pkgs.amnezia-vpn.overrideAttrs (old: {
        preConfigure = (old.preConfigure or "") + ''
          export PROD_AGW_PUBLIC_KEY="$(printf '%s' "$PROD_AGW_PUBLIC_KEY" | sed 's/\\n$//')"
          export DEV_AGW_PUBLIC_KEY="$(printf '%s' "$DEV_AGW_PUBLIC_KEY" | sed 's/\\n$//')"
        '';
      });
    };

    zoom-us.enable = true;
  };
}
