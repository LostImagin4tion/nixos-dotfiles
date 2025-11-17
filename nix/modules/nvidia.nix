{ config, lib, pkgs, ... }:

{
  hardware = {
    # OpenGL
    graphics.enable = true;

    nvidia = {
      modesetting.enable = true;

      powerManagement = {
        # Nvidia power management. Experimental, and can cause sleep/suspend to fail.
        # Enable this if you have graphical corruption issues or application crashes after waking
        # up from sleep. This fixes it by saving the entire VRAM memory to /tmp/ instead 
        # of just the bare essentials.
        enable = false;

        # Fine-grained power management. Turns off GPU when not in use.
        # Experimental and only works on modern Nvidia GPUs (Turing or newer).
        finegrained = false; 
      };

      # Use the NVidia open source kernel module. Supported GPUs is at: 
      # https://github.com/NVIDIA/open-gpu-kernel-modules#compatible-gpus 
      open = true;

      # Enable the Nvidia settings menu, accessible via `nvidia-settings`.
      nvidiaSettings = true;

      # prime = {
      #   intelBusId = "PCI:0:2:0";
      #   nvidiaBusId = "PCI:2:0:0";

      #   sync.enable = true;
      # };

      package = config.boot.kernelPackages.nvidiaPackages.stable;
      # package = config.boot.kernelPackages.nvidiaPackages.mkDriver {
      #   version = "580.105.08";
      #   sha256_64bit = lib.fakeSha256;
      #   sha256_aarch64 = lib.fakeSha256;
      #   openSha256 = lib.fakeSha256;
      #   settingsSha256 = lib.fakeSha256;
      #   persistencedSha256 = lib.fakeSha256;
      # };
    };
    
    nvidia-container-toolkit.enable = true;
  };

  # Load nvidia driver for Xorg and Wayland
  services.xserver = {
    enable = true;
    videoDrivers = [
      "nvidia"
    ];
  };

  environment.sessionVariables = { 
    LIBVA_DRIVER_NAME = "nvidia";
    GBM_BACKEND = "nvidia-drm";
    __GLX_VENDOR_LIBRARY_NAME = "nvidia";
  };
}
