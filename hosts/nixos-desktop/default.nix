{ config, pkgs, ... }: 

{
  imports = [ 
      ./hardware-configuration.nix
      ../../modules/common.nix
      ../../modules/user.nix
      ../../modules/gnome.nix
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
  programs.firefox.enable = true;
  environment.systemPackages = with pkgs; [
    qbittorrent
  ];

  # Gaming stuff and optimization
  programs.gamemode.enable = true;
  programs.gamescope.enable = true;

  # Disable the nixos documentation file
  documentation.nixos.enable = false;

  # Flatpaks
  services.flatpak.enable = true;
  services.flatpak.update.onActivation = true;
  services.flatpak.packages = [
    "org.telegram.desktop"
    "dev.vencord.Vesktop"
    "com.heroicgameslauncher.hgl"
    "com.valvesoftware.Steam"
    "com.github.tchx84.Flatseal"
    "org.prismlauncher.PrismLauncher"
  ];

  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  system.stateVersion = "26.05"; 
}
