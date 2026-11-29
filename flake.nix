{
  description = "System flake";

  inputs = {
    nixpkgs.url = "https://channels.nixos.org/nixpkgs-26.11/nixexprs.tar.zst";
    nixpkgs-unstable.url = "https://channels.nixos.org/nixpkgs-unstable/nixexprs.tar.zst";
    nix-flatpak.url = "github:gmodena/nix-flatpak/?ref=latest";
  };

  outputs = { nixpkgs, nixpkgs-unstable, nix-flatpak, ... }: 
  let
    pkgs = nixpkgs-unstable.legacyPackages."x86_64-linux";
  in
  {

    nixosConfigurations.nixos-desktop = nixpkgs.lib.nixosSystem {
      modules = [ nix-flatpak.nixosModules.nix-flatpak ./hosts/nixos-desktop ];
    };

    devShells."x86_64-linux".default = pkgs.mkShell {
      name = "dotfiles";
      packages = with pkgs; [ nixd nil zsh ];
      shellHook = ''
        exec zsh
      '';
    };
  };
}
