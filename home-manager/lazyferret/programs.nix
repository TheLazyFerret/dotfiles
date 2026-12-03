{ pkgs, ... }: {

  # Firefox.
  programs.firefox.enable = true;
  
  # List of small utilities and normal programs that doesn't not require much configuration.
  home.packages = with pkgs; [
    heroic # Game launcher for GOG
    qbittorrent # Torrent client
    distrobox # FHS environment
    vesktop # Better discord client
    prismlauncher # Better minecraft client
    telegram-desktop # Normal telegram
    htop # Terminal resource usage utility.
    bat # A pretty cat alternative.
  ];

  # Hide the ones that provided a *useless desktop entry.
  xdg.desktopEntries.htop = {
    name = "htop";
    noDisplay = true;
  };
}
