{ conifg, ... }:

{
  services = {
    printing.enable = true;

    # === KDE ===
    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;

    # === Hyprland ===
    hypridle.enable = true;
    blueman.enable = true;
    gnome.gnome-keyring.enable = true;

    pulseaudio.enable = false;

    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
      jack.enable = true;
    };

    openssh.enable = true;
    
    flatpak.enable = true;
  };
}
