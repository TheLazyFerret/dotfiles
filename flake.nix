{
  description = "System flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, nixpkgs-unstable, home-manager, ... }: 
  let
    system = "x86_64-linux";
    pkgs = nixpkgs-unstable.legacyPackages.${system};
  in
  {

    nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
      modules = [ ./hosts/nixos-desktop ];
    };

    nixosConfigurations.nixos-laptop = nixpkgs.lib.nixosSystem {
      modules = [ 
        ./hosts/nixos-laptop 
        home-manager.nixosModules.home-manager 
        {
          home-manager.useGlobalPkgs = true;
          home-manager.useUserPackages = true;
          home-manager.extraSpecialArgs = { inherit inputs; };
          home-manager.users.jdoe = ./home.nix;
        }
      ];
    };

    devShells.${system}.default = pkgs.mkShell {
      name = "dotfiles";
      packages = with pkgs; [ nixd nil ];
    };
  };
}
