{ lib, pkgs, ... }:

let
  # Keep the vendor bundle intact. The default Zulu install adds files inside
  # Contents/Home, which breaks codesign verification of the JDK used by IDEs.
  jdk = pkgs.jdk21.overrideAttrs {
    installPhase = ''
      bundle="$out/Library/Java/JavaVirtualMachines/zulu-21.jdk"
      mkdir -p "$bundle"
      mv Contents "$bundle/"
      ln -s "$bundle"/Contents/Home/* "$out/"

      # Keep the extra JNI header links outside the signed bundle.
      unlink "$out/include"
      mkdir "$out/include"
      ln -s "$bundle"/Contents/Home/include/{*,darwin/*_md.h} "$out/include/"
    '';
  };

  # rbenv discovers its install and uninstall subcommands on PATH.
  rubyBuild = pkgs.stdenvNoCC.mkDerivation (final: {
    pname = "ruby-build";
    version = "20260716";
    src = pkgs.fetchurl {
      url = "https://github.com/rbenv/ruby-build/archive/refs/tags/v${final.version}.tar.gz";
      sha256 = "591d0cd20f1c4b335dbe1257037e74385002a788f9bf0a3dec034bbc2108be84";
    };
    dontBuild = true;
    installFlags = [ "PREFIX=$(out)" ];
  });

  gradleProfiler = pkgs.fetchzip (final: {
    pname = "gradle-profiler";
    version = "0.26.0";
    url = "https://github.com/gradle/gradle-profiler/releases/download/v${final.version}/gradle-profiler-${final.version}.zip";
    hash = "sha256-ozPBIUEXviRmkSMzgy5pdZDMCqK9juDWzXh/cnB2BKo=";
  });

  astIndex = pkgs.fetchzip (final: {
    pname = "ast-index";
    version = "3.50.0";
    url = "https://github.com/defendend/Claude-ast-index-search/releases/download/v${final.version}/ast-index-v${final.version}-darwin-arm64.tar.gz";
    hash = "sha256-1pV0Xeviz7LpWtybjBPQyr/NiHpLgFu8ibC2IYZxFhc=";
    postFetch = ''
      mkdir "$out/bin"
      mv "$out/ast-index" "$out/bin/"
    '';
  });
in
{
  environment = {
    variables = with pkgs; {
      JAVA_HOME = toString jdk;
      # Older Ruby extensions don't consistently use pkg-config.
      RUBY_CONFIGURE_OPTS = lib.concatStringsSep " " [
        "--with-opt-include=${libyaml.dev}/include:${readline.dev}/include"
        "--with-opt-lib=${libyaml}/lib:${readline}/lib"
      ];
      # autoreconf needs pkg.m4 for PKG_CHECK_MODULES.
      ACLOCAL_PATH = "${pkgconf}/share/aclocal";
      # Keep the Nix library path in pkgconf's linker flags.
      PKG_CONFIG_SYSTEM_LIBRARY_PATH = "/usr/lib";
      PKG_CONFIG_PATH = [
        (lib.makeSearchPathOutput "dev" "lib/pkgconfig" [
          ffmpeg
          libffi
          libpkgconf
          libyaml
          ncurses
          openssl
          python314
          readline
          sqlite
        ])
        "${zlib.dev}/share/pkgconfig"
        # macFUSE installs fuse.pc and fuse3.pc here.
        "/usr/local/lib/pkgconfig"
      ];
    };
    # Give IDEs a stable bundle path under /run/current-system/sw.
    pathsToLink = [ "/Library/Java/JavaVirtualMachines" ];
    systemPackages = with pkgs; [
      astIndex
      autoconf
      automake
      clickhouse
      cmakeCurses
      ffmpeg
      (writeShellScriptBin "gradle-profiler" ''
        export JAVA_HOME="${jdk}"
        exec ${gradleProfiler}/bin/gradle-profiler "$@"
      '')
      jdk
      ninja
      # Use the OpenSSL 4 CLI without changing the libraries used by pkg-config.
      openssl_4_1.bin
      pkg-config
      pkgconf
      (python314.withPackages (ps: [ ps.pip ps.wheel ]))
      rbenv
      rubyBuild
    ];
  };
}
