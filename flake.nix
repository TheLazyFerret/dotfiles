{
  description = "System flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = { nixpkgs, nixpkgs-unstable, nix-flatpak, ... }: 
  let
    system = "x86_64-linux";
    pkgs = nixpkgs-unstable.legacyPackages.${system};
  in
  {

    nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
      modules = [ nix-flatpak.nixosModules.nix-flatpak ./hosts/nixos-desktop ];
    };

    devShells.${system}.default = pkgs.mkShell {
      name = "dotfiles";
      packages = with pkgs; [ nixd nil ];
    };
  };
}
