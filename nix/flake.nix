{
  description = "NixOS workstation";

  inputs.nixpkgs.url = "github:NixOS/nixpkgs/nixos-26.11";

  outputs = { nixpkgs, ... }: {
    nixosConfigurations.nixos-lostimagination = nixpkgs.lib.nixosSystem {
      modules = [ ./configuration.nix ];
    };

    packages.aarch64-darwin.vscode = (import nixpkgs {
      system = "aarch64-darwin";
      config.allowUnfreePredicate = pkg: nixpkgs.lib.getName pkg == "vscode";
    }).vscode;
  };
}
