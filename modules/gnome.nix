{ config, pkgs, ... }:

{
  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  environment.gnome.excludePackages = with pkgs; [
    gnome-tour
    yelp # Help app
    epiphany # Gnome web browser
    gnome-maps
    gnome-music
    gnome-connections
    simple-scan
  ];

}
