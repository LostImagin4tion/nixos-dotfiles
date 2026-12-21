{ config, pkgs, ... }:

{
  programs = {
    # === Hyprland ===
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
      portalPackage = pkgs.xdg-desktop-portal-hyprland;
    };

    nm-applet.enable = true;
    hyprlock.enable = true;
    starship = {
      enable = true;
    };

    # === Other ===

    gdk-pixbuf.modulePackages = [ pkgs.librsvg ];

    zsh = {
      enable = true;
      enableCompletion = true;
      autosuggestions.enable = true;
      syntaxHighlighting.enable = true;

      ohMyZsh = {
        enable = true;
        plugins = [
          "git"
        ];
        theme = "robbyrussell";
      };

      histSize = 10000;
      histFile = "$HOME/.zsh_history";
    };

    git = {
      enable = true;
      config = {
        user.name = "LostImagin4ion";
        user.email = "danilov6083@outlook.com";
        
        init.defaultBranch = "main";
      };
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
