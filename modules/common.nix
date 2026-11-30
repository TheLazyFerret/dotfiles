{ pkgs, ... }:

{
  # Swap file.
  swapDevices = [
    {
      device = "/var/lib/swapfile";
      size = 8 * 1024; # 8 GiB
    }
  ];

  # Hibernation most of the times doesn't work on linux. Also I don't use it.
  systemd.targets.hibernate.enable = false;
  systemd.targets.hybrid-sleep.enable = false;
  systemd.targets.suspend-then-hibernate.enable = false;

  # Enable flakes and other commands.
  nix.settings.experimental-features = [
    "nix-command"
    "flakes"
  ];

  # Disable the nixos documentation app.
  documentation.nixos.enable = false;

  # Firmware updates.
  services.fwupd.enable = true;

  # Optimization of the store.
  nix.optimise = {
    automatic = true;
    persistent = true;
  };

  # Delete *unused stuff older than 30d
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
    persistent = true;
  };

  # Install vim
  programs.vim = {
    enable = true;
    defaultEditor = true;
  };

  # Enable zsh
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestions.enable = true;
    syntaxHighlighting.enable = true;
  };

  # Packages
  environment.systemPackages = with pkgs; [
    # Basic stuff
    htop
    git
    tree
    fastfetch
    micro # Alternative and pretty nice simple text editor

    # Other utilities
    tealdeer
    bat
    starship
  ];

  # Container configuration (podman)
  virtualisation.podman = {
    enable = true;
    dockerCompat = true;
    defaultNetwork.settings.dns_enabled = true;
  };
}
