{ config, pkgs, ... }:

{
  imports = [
    <home-manager/nixos>

    ./hardware-configuration.nix
  ];

  nixpkgs.config.allowUnfree = true;

  users.users.lostimagin4tion = {
    isNormalUser = true;
    description = "lostimagin4tion";
    extraGroups = [ "networkmanager" "wheel" "video" "input" ];
  };

  home-manager = {
    useGlobalPkgs = true;

    users.lostimagin4tion = { pkgs, ...}: {
      home = { 
        packages = with pkgs; [
          google-chrome
          telegram-desktop
          obsidian
          discord
          vscode
        ];

        stateVersion = "25.05";
      };
    };
  };

  programs = {
    hyprland = {
      enable = true;
      withUWSM = true;
      xwayland.enable = true;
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

    # === hyprland ===
    nm-applet.enable = true;
    hyprlock.enable = true;
    starship = {
      enable = true;
    };

    gdk-pixbuf.modulePackages = [ pkgs.librsvg ];
  };

  fonts.packages = with pkgs; [
    nerd-fonts.caskaydia-cove
    nerd-fonts.iosevka
    nerd-fonts.fira-code
  ];

  environment = {
    systemPackages = with pkgs; [
      # libs
      librsvg

      # utils
      killall
      zip
      unzip
      htop
      wget
      curl
      wl-clipboard

      # apps
      neovim
      stow

      # === hyprland ===
      # libs
      font-awesome
      libnotify

      # utils
      nwg-look
      swaynotificationcenter
      xdg-desktop-portal-gtk
      hyprshot
      pamixer
      pavucontrol
      brightnessctl

      # apps
      kitty
      waybar
      rofi-wayland
      hyprpaper
      starship
      wlogout

      (python311.withPackages (ps: with ps; [
        requests
      ]))
    ];

    sessionVariables = {
      NIXOS_OZONE_WL = "1";
    };
  };

  xdg.portal = {
    enable = true;
    xdgOpenUsePortal = true;
    extraPortals = [ pkgs.xdg-desktop-portal-gtk ];
  };

  hardware = {
    bluetooth.enable = true;

    graphics.enable = true;
    nvidia.modesetting.enable = true;
  };

  services = {
    # === hyprland ===
    hypridle.enable = true;
    blueman.enable = true;
    gnome.gnome-keyring.enable = true;

    # === KDE ===
    displayManager.sddm.enable = true;
    desktopManager.plasma6.enable = true;

    # other
    printing.enable = true;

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

  security = {
    rtkit.enable = true;  
  };

  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 14d";
  };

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

  networking = {
    hostName = "nixos-lostimagin4tion";
    networkmanager.enable = true;
  };

  time.timeZone = "Europe/Moscow";

  i18n = {
    defaultLocale = "en_US.UTF-8";

    extraLocaleSettings = {
      LC_ADDRESS = "ru_RU.UTF-8";
      LC_IDENTIFICATION = "ru_RU.UTF-8";
      LC_MEASUREMENT = "ru_RU.UTF-8";
      LC_MONETARY = "ru_RU.UTF-8";
      LC_NAME = "ru_RU.UTF-8";
      LC_NUMERIC = "ru_RU.UTF-8";
      LC_PAPER = "ru_RU.UTF-8";
      LC_TELEPHONE = "ru_RU.UTF-8";
      LC_TIME = "ru_RU.UTF-8";
    };
  };

  # This value determines the NixOS release from which the default
  # settings for stateful data, like file locations and database versions
  # on your system were taken. It‘s perfectly fine and recommended to leave
  # this value at the release version of the first install of this system.
  # Before changing this value read the documentation for this option
  # (e.g. man configuration.nix or on https://nixos.org/nixos/options.html).
  system.stateVersion = "25.05"; # Did you read the comment?
}
