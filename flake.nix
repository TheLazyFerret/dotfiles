{
  description = "System flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = { self, nixpkgs, nix-flatpak, ... }: {
    nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
      modules = [ nix-flatpak.nixosModules.nix-flatpak ./hosts/nixos-desktop ];
    };
  };
}
