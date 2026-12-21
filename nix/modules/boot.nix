{ lib, pkgs, ... }:

let
  windowsEsp = import ./windows-esp.nix;
in
{
  assertions = [
    {
      assertion = windowsEsp == null || builtins.match "HD[0-9A-Za-z]+" windowsEsp != null;
      message = "Use the consistent HD name from EDK2 'map -c', without a trailing colon.";
    }
  ];

  boot = {
    loader = {
      timeout = 30;
      systemd-boot = {
        enable = true;
        configurationLimit = 20;

        # The Windows ESP is on the other SSD. Only expose the interactive
        # shell during discovery. NixOS keeps the EFI binary for chainloading.
        edk2-uefi-shell.enable = windowsEsp == null;
        windows = lib.optionalAttrs (windowsEsp != null) {
          main = {
            title = "Windows";
            efiDeviceHandle = windowsEsp;
            sortKey = "a_windows";
          };
        };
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
