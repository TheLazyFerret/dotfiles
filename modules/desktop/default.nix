# Module for everything I need for my gnome desktop
{ pkgs, ... }:

{
  # Imports all necessary stuff, so I can simply import this file
  imports = [
    ./gnome.nix
    ./sound.nix
  ];

  # Packages
  environment.systemPackages = with pkgs; [
    heroic # Game launcher for GOG
    qbittorrent # Torrent client
    zed-editor # IDE
    distrobox # FHS environment
  ];
  programs.firefox.enable = true;

  # Gaming
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;
  hardware.steam-hardware.enable = true;

  # Flatpaks, mostly for propietary stuff
  services.flatpak.enable = true;
  services.flatpak.update.onActivation = true;
  services.flatpak.packages = [
    "org.telegram.desktop"
    "org.telegram.desktop"
    "dev.vencord.Vesktop"
    "com.valvesoftware.Steam"
    "com.github.tchx84.Flatseal"
    "org.prismlauncher.PrismLauncher"
  ];

  # Enable nix-ld for dynamic linking some programs.
  programs.nix-ld = {
    enable = true;
    # libraries = with pkgs; [];
  };

}
