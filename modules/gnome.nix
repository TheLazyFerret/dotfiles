{ pkgs, ... }:

{
  imports = [
    ./sound.nix
  ];

  services.xserver.enable = false;

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  services.gnome.gnome-software.enable = false;

  environment.gnome.excludePackages = with pkgs; [
    simple-scan
    yelp # Help app
    epiphany # Gnome web browser
    snapshot # Camera
    gnome-maps
    gnome-music
    gnome-connections
    gnome-weather
    gnome-extensions-app
    gnome-tour
    gnome-contacts
  ];

}
