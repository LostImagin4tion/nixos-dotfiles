{ lib, pkgs, ... }:

let
  llvm = pkgs.llvmPackages_23;

  # nixpkgs keeps the sanitizer headers of compiler-rt out of the clang wrapper.
  clang = llvm.clang.override {
    nixSupport.libc-cflags = [
      "-idirafter"
      "${llvm.compiler-rt.dev}/include"
    ];
  };
in
{
  environment = {
    systemPackages = with pkgs; [
      # Native builds
      bison
      clinfo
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
      flutter
      go
      gopls
      jdk25
      nodejs_26
      (python315.withPackages (ps: [ ps.pyyaml ]))
      rustup

      # Containers, databases and documents
      kubectl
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
  };
}
