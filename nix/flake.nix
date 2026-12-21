{
  description = "NixOS workstation and Apple Silicon Mac";

  inputs = {
    nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";
    nix-darwin = {
      url = "git+https://github.com/nix-darwin/nix-darwin.git?ref=nix-darwin-26.11&shallow=1";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = { nixpkgs, nix-darwin, ... }:
    let
      mac = nix-darwin.lib.darwinSystem {
        modules = [ ./darwin.nix ];
      };
    in
    {
      nixosConfigurations.nixos-lostimagination = nixpkgs.lib.nixosSystem {
        modules = [ ./configuration.nix ];
      };

      darwinConfigurations.mac = mac;
      packages.aarch64-darwin = {
        inherit (mac.pkgs) vscode;
        inherit (nix-darwin.packages.aarch64-darwin) darwin-rebuild;
      };
    };
}
