{
  description = "System flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
  };

  outputs = { self, nixpkgs, ... }: {
    nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
      modules = [ ./hosts/nixos-desktop ];
    };
  };
}
