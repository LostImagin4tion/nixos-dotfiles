{ config, lib, pkgs, casks, spotify-dmg, ... }:

let
  llvm = pkgs.llvmPackages_23;

  # nixpkgs keeps the sanitizer headers of compiler-rt out of the clang wrapper.
  clang = llvm.clang.override {
    nixSupport.libc-cflags = [
      "-idirafter"
      "${llvm.compiler-rt.dev}/include"
    ];
  };

  # Valve ships a tarball inside a ZIP. Ignore AppleDouble metadata.
  steamMac = casks.steam.overrideAttrs {
    unpackPhase = ''
      unzip -p "$src" SteamMacBootstrapper.tar.gz | tar --exclude='._*' -xzf -
    '';
  };

  # Select only the app bundle, skipping CLI wrappers and Microsoft AutoUpdate.
  bundle = app: pkg: rec {
    name = "Applications/${app}.app";
    path = "${pkg}/${name}";
  };
in
{
  nixpkgs = {
    hostPlatform = "aarch64-darwin";
    config.allowUnfree = true;
  };
  # Set to false if Determinate manages the Nix daemon.
  nix = {
    enable = true;
    settings = lib.mkIf config.nix.enable {
      experimental-features = [ "nix-command" "flakes" ];
    };
  };

  fonts.packages = [
    pkgs.nerd-fonts.roboto-mono
  ];

  programs = {
    zsh.enable = false;
    fish = {
      enable = true;
      interactiveShellInit = "__git.init";
    };
    mas = {
      enable = true;
      user = "lostimagin4tion";
      update = false;
      packages.PDFgear = 6469021132;
    };
  };

  environment = {
    systemPackages = with pkgs; [
      # Applications and their command line tools
      android-studio.unwrapped
      betterdisplay
      bruno
      chatgpt
      claude-code
      codex
      flutter
      ghostty-bin
      google-chrome
      podman-desktop
      vscode
      vulkan-caps-viewer
      (linkFarm "mac-apps" [
        { name = "Applications/Xcode.app"; path = darwin.xcode_27_2; }
        (bundle "Microsoft Excel" casks.microsoft-excel)
        (bundle "Microsoft PowerPoint" casks.microsoft-powerpoint)
        (bundle "Microsoft Word" casks.microsoft-word)
        (bundle "Steam" steamMac)
        (bundle "Telegram" casks.telegram)
        (bundle "Zen" casks.zen)
      ])
      # Preserve the vendor signatures on both app bundles.
      (spotify.overrideAttrs {
        # Use Spotify's own download instead of the Wayback Machine snapshot.
        src = builtins.path { path = spotify-dmg.outPath; name = "SpotifyARM64.dmg"; };
        version = "latest";
        dontFixup = true;
      })
      (zoom-us.overrideAttrs { dontFixup = true; })

      # Shell and development tools
      dotter
      git
      gh
      gnupg
      fishPlugins.plugin-git
      starship
      just
      neovim
      nss_latest.tools
      rclone
      zstd

      # Native builds
      bison
      clinfo
      cmakeCurses
      cmakeCurses.man
      clang
      (llvm.clang-tools.override { inherit clang; })
      (lib.lowPrio llvm.clang-unwrapped)
      llvm.libclang.dev
      llvm.lld
      llvm.llvm
      llvm.llvm.dev
      llvm.mlir
      (lib.lowPrio llvm.tblgen)
      ninja
      pkg-config
      pkgconf
      re2c

      # Vulkan and shader compilers
      vulkan-tools
      vulkan-validation-layers
      moltenvk.bin
      directx-shader-compiler
      glslang.bin
      shaderc.bin
      spirv-cross
      spirv-tools

      # Language toolchains
      go
      gopls
      jdk25
      nodejs_26
      (python315.withPackages (ps: [ ps.pyyaml ]))
      rustup
      uv

      # Containers, databases and documents
      kubectl
      podman
      podman-compose
      postgresql
      postgresql.dev
      postgresql.pg_config
      sqlx-cli
      (texliveSmall.withPackages (ps: with ps; [
        latexmk

        # Russian hyphenation and T2A fonts for pdfLaTeX
        babel-russian
        hyphen-russian
        cyrillic
        lh
        cm-super

        # Fonts and document templates
        fontawesome5
        sourcesanspro
        libertine
        asana-math
        accsupp
        enumitem
        ifmtarg
        lualatex-math
        tcolorbox
        tikzfill
        xifthen
        comment
        epigraph
        nextpage
        lastpage
        lipsum
        preprint
        sectsty
        todonotes

        # Standalone diagrams
        standalone
        pgfplots
        siunitx
        spath3
        tikzducks
        tikzlings
      ]))
      graphicsmagick_q16
      (poppler-utils.override {
        gpgmeSupport = true;
        gpgme = gpgmepp;
      })
    ];

    pathsToLink = [ "/share/vulkan/explicit_layer.d" ];

    variables = with pkgs; {
      JAVA_HOME = toString jdk25.home;
      # Global npm installs need a writable prefix outside the Nix store.
      NPM_CONFIG_PREFIX = "$HOME/.local";
      CMAKE_PREFIX_PATH = map toString [
        libx11.dev
        xorgproto
        libx11
        postgresql.dev
        postgresql.lib
        llvm.llvm.dev
        llvm.libclang.dev
        llvm.mlir.dev
        llvm.openmp.dev
        llvm.openmp
        vulkan-headers
        vulkan-loader
        vulkan-loader.dev
        moltenvk.dev
        moltenvk
        directx-shader-compiler.dev
        directx-shader-compiler
        shaderc.dev
        shaderc.lib
        glslang.dev
        glslang.out
        spirv-headers
        spirv-tools.dev
        spirv-tools.lib
        spirv-cross
      ];
      # Otherwise pkgconf drops the Nix store path for its own library.
      PKG_CONFIG_SYSTEM_LIBRARY_PATH = "/usr/lib";
      # pkgconf also resolves Requires.private when querying libpq's C flags.
      PKG_CONFIG_PATH = [
        (lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
          postgresql
          libpkgconf
          graphicsmagick_q16
          vulkan-loader
          shaderc
          spirv-cross
          spirv-tools
          openssl
          curlMinimal
          libssh2
          nghttp2
        ])
        (lib.makeSearchPathOutput "dev" "share/pkgconfig" [ spirv-headers zlib ])
      ];
    };

    shells = [ pkgs.fish ];
  };

  # nix-darwin uses both spellings in its permission check and app sync.
  system.systemBuilderArgs.activationScript =
    let
      script = config.system.activationScripts.script.text;
      paths = [ "/Applications/Nix Apps" "/Applications/Nix\\ Apps" ];
    in
    assert lib.all (path: lib.hasInfix path script) paths;
    builtins.replaceStrings paths (map (_: "/Applications/NixApps") paths) script;

  security.pam.services.sudo_local.touchIdAuth = true;

  # Keep the initial compatibility level when updating nix-darwin.
  system.stateVersion = 7;
}
