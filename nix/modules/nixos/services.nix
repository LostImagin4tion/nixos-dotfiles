{ ... }:

{
  services = {
    printing.enable = true;
    flatpak.enable = true;

    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;

    pulseaudio.enable = false;
    pipewire = {
      enable = true;
      alsa.enable = true;
      pulse.enable = true;
    };

    openssh = {
      enable = true;
      settings = {
        AuthenticationMethods = "publickey";
        PasswordAuthentication = false;
        KbdInteractiveAuthentication = false;
      };
    };
  };
}
