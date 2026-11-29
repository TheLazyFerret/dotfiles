{ pkgs, ... }: 

{
  imports = [ 
      ./hardware-configuration.nix
      ./suspend.nix
      ../../modules/common.nix
      ../../modules/user.nix
      ../../modules/gnome.nix
      ../../modules/nix-ld.nix
      ../../modules/container.nix
  ];

  # Bootloader and kernel
  boot.loader.systemd-boot.enable = true;
  boot.loader.efi.canTouchEfiVariables = true;
  boot.kernelPackages = pkgs.linuxPackages_latest;

  # Network
  networking.hostName = "nixos-desktop";
  networking.networkmanager.enable = true;

  # Localization
  time.timeZone = "Atlantic/Canary";
  i18n.defaultLocale = "es_ES.UTF-8";
  i18n.extraLocaleSettings = {
    LC_ADDRESS = "es_ES.UTF-8";
    LC_IDENTIFICATION = "es_ES.UTF-8";
    LC_MEASUREMENT = "es_ES.UTF-8";
    LC_MONETARY = "es_ES.UTF-8";
    LC_NAME = "es_ES.UTF-8";
    LC_NUMERIC = "es_ES.UTF-8";
    LC_PAPER = "es_ES.UTF-8";
    LC_TELEPHONE = "es_ES.UTF-8";
    LC_TIME = "es_ES.UTF-8";
  };

  # Keymap
  console.keyMap = "us-acentos";
  services.xserver.xkb = {
    layout = "us";
    variant = "intl";
  };

  # Packages
  environment.systemPackages = with pkgs; [
    heroic      # Game launcher for GOG
    qbittorrent # Torrent client
    zed-editor  # IDE
    distrobox   # FHS and fun stuff container
  ];
  programs.firefox.enable = true;

  # Gaming stuff and optimization
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;
  hardware.steam-hardware.enable = true;

  # Flatpaks
  # Mostly for pripietary stuff, 
  # or packages that simply works better on flatpak.
  services.flatpak.enable = true;
  services.flatpak.update.onActivation = true;
  services.flatpak.packages = [
    "org.telegram.desktop"
    "dev.vencord.Vesktop"
    "com.valvesoftware.Steam"
    "com.github.tchx84.Flatseal"
    "org.prismlauncher.PrismLauncher"
  ];

  system.stateVersion = "26.05"; 
}
