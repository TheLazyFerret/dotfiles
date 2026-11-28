{ pkgs, ... }:

{

  # Enable nix-ld for dynamic linking.
  programs.nix-ld = {
    enable = true;
    # Additional libraries.
    libraries = with pkgs; [

    ];
  };

}
