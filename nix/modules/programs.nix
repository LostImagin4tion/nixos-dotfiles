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

    amnezia-vpn.enable = true;
    zoom-us.enable = true;
  };
}
