{ pkgs, ... }:

{
  # Import the sound module.
  imports = [
    ./sound.nix
  ];

  # Disable the X11 session.
  services.xserver.enable = false;

  services.displayManager.gdm.enable = true;
  services.desktopManager.gnome.enable = true;

  # Disable the gnome-software app.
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

  # Additional programs and extensions.
  environment.systemPackages = with pkgs; [
    gnome-extension-manager
    gnomeExtensions.appindicator
    gnomeExtensions.caffeine
  ];

}
