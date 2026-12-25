{
  description = "NixOS workstation and Apple Silicon Mac";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    brew-api = {
      url = "github:BatteredBunny/brew-api";
      flake = false;
    };
    brew-nix = {
      url = "github:BatteredBunny/brew-nix";
      inputs.nixpkgs.follows = "nixpkgs";
      inputs.nix-darwin.follows = "nix-darwin";
      inputs.brew-api.follows = "brew-api";
    };
    spotify-dmg = {
      url = "file+https://download.scdn.co/SpotifyARM64.dmg";
      flake = false;
    };
    nix-darwin = {
      url = "git+https://github.com/nix-darwin/nix-darwin.git?ref=nix-darwin-26.11&shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, nix-darwin, brew-nix, spotify-dmg, ... }:
    let
      mac = nix-darwin.lib.darwinSystem {
        specialArgs = {
          casks = brew-nix.packages.aarch64-darwin;
          inherit spotify-dmg;
        };
        modules = [ ./darwin/configuration.nix ];
      };
    in
    {
      nixosConfigurations.nixos-lostimagination = nixpkgs.lib.nixosSystem {
        modules = [ ./nixos/configuration.nix ];
      };

      darwinConfigurations.mac = mac;
      packages.aarch64-darwin = {
        inherit (mac.pkgs) vscode;
        inherit (nix-darwin.packages.aarch64-darwin) darwin-rebuild;
        # The macOS installer preserves signature attributes and registers the VPN service.
        amneziavpn-installer = brew-nix.packages.aarch64-darwin.amneziavpn.src;
      };
    };
}
