{
  description = "System flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    home-manager = {
      url = "github:nix-community/home-manager/release-26.11";
      inputs.nixpkgs.follows = "nixpkgs";
    };
  };

  outputs = inputs@{ nixpkgs, nixpkgs-unstable, home-manager, ... }:
  let
    system = "x86_64-linux";
    username = "lazyferret";
    fullname = "LazyFerret";
    homemanager-config = {
      home-manager.useGlobalPkgs = true;
      home-manager.useUserPackages = true;
      home-manager.extraSpecialArgs = { inherit inputs username; };
      home-manager.users.${username} = ./home-manager/${username};
    };
  in
  {

    nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit username fullname; };
      modules = [
        ./hosts/nixos-desktop
        ./modules/user.nix
        home-manager.nixosModules.home-manager
        homemanager-config
      ];
    };

    nixosConfigurations.nixos-laptop = nixpkgs.lib.nixosSystem {
      specialArgs = { inherit username fullname; };
      modules = [
        ./hosts/nixos-laptop
        ./modules/user.nix
        home-manager.nixosModules.home-manager
        homemanager-config
      ];
    };

    devShells.${system}.default = nixpkgs-unstable.legacyPackages.${system}.mkShell {
      name = "dotfiles";
      packages = with nixpkgs-unstable.legacyPackages.${system}; [ nixd nil ];
    };
  };
}
