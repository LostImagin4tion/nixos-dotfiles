{
  description = "NixOS workstation";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.nixos-lostimagination = nixpkgs.lib.nixosSystem {
      modules = [ ./nix/configuration.nix ];
    };

    checks.x86_64-linux.jupyterhub =
      nixpkgs.legacyPackages.x86_64-linux.testers.runNixOSTest ./nix/tests/jupyterhub.nix;
  };
}
