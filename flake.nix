{
  description = "System flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
  };

  outputs = { nixpkgs, nixpkgs-unstable, ... }: 
  let
    system = "x86_64-linux";
    pkgs = nixpkgs-unstable.legacyPackages.${system};
  in
  {

    nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
      modules = [ ./hosts/nixos-desktop ];
    };

    nixosConfigurations.nixos-laptop = nixpkgs.lib.nixosSystem {
      modules = [ ./hosts/nixos-laptop ];
    };

    devShells.${system}.default = pkgs.mkShell {
      name = "dotfiles";
      packages = with pkgs; [ nixd nil ];
    };
  };
}
