# Module for everything I need for my gnome desktop
{ pkgs, lib, ... }:

{
  # Imports all necessary stuff, so I can simply import this file.
  imports = [
    ./gnome.nix
    ./sound.nix
  ];

	# Allow only selected packages from unfree.
	nixpkgs.config.allowUnfreePredicate = pkg: builtins.elem (lib.getName pkg) [
		"steam"
		"steam-unwrapped"
	];

	# Gaming options.
	programs.gamemode.enable = true;
	programs.gamescope.enable = true;
  hardware.steam-hardware.enable = true;

  # Steam configuration.
  programs.steam = {
		enable = true;
		extraCompatPackages = with pkgs; [ proton-ge-bin ];
		extraPackages = with pkgs; [ adwaita-icon-theme ]; # Fix for the cursor theme in gnome.
  };

  # Enable nix-ld for dynamic linking some programs.
  programs.nix-ld = {
    enable = true;
    # libraries = with pkgs; [];
  };

}
