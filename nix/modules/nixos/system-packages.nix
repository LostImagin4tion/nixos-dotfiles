{ pkgs, ... }:

{
  environment.systemPackages = with pkgs; [
    librsvg

    # utils
    fastfetch
    killall
    zip
    unzip
    htop
    wget
    curl
    wl-clipboard
    nvtopPackages.full
    lshw
    pipewire.jack # Run JACK clients with pw-jack.
    llvmPackages_23.clang-tools

    # apps
    codex
    ghostty
  ];
}
