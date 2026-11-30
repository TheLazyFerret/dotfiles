{ pkgs, ... }:

{
  imports = [
    # Modules
    ../../modules/common.nix # Basic stuff
    ../../modules/user.nix # User definition
    ../../modules/desktop # Desktop configuration
    # Hosts .nix files.
    ./hardware-configuration.nix
    ./suspend-fix.nix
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

  # Packages only for this host.
  # environment.systemPackages = with pkgs; [];

  system.stateVersion = "26.05";
}
