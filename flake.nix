{
  description = "NixOS workstation";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.nixos-lostimagination = nixpkgs.lib.nixosSystem {
      modules = [ ./nix/configuration.nix ];
    };
  };
}
