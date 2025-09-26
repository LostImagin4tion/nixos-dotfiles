{ config, pkgs, ... }:

{
  boot = {
    loader = {
      systemd-boot = {
        enable = true;
        configurationLimit = 50;
      };
      efi.canTouchEfiVariables = true;
      
      #grub = {
      #  enable = true;
      #  device = "nodev";
      #  efiSupport = true;
      #  useOSProber = true;
      #};
    };

    kernelPackages = pkgs.linuxPackages_latest;
    kernelParams = [ "acpi_backlight=video" ];
  };
}
