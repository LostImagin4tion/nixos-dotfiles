{ config, pkgs, ... }:

{
  programs = {
    # === Hyprland ===
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
    };

    nm-applet.enable = true;
    hyprlock.enable = true;
    starship = {
      enable = true;
    };

    # === Other ===

    gdk-pixbuf.modulePackages = [ pkgs.librsvg ];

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
