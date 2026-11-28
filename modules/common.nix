{ pkgs, config, ... }: 

{
  # Enable flakes and other commands.
  nix.settings.experimental-features = [ "nix-command" "flakes" ];

  # Disable the nixos documentation file.
  documentation.nixos.enable = false;

  # Firmware updates.
  services.fwupd.enable = true;

  # Optimization of the store.
  nix.optimise.automatic = true;
  
  # Delete *unused stuff older than 30d
  nix.gc = {
    automatic = true;
    dates = "weekly";
    options = "--delete-older-than 30d";
  };

  # Install vim
  programs.vim = {
    enable = true;
    defaultEditor = true;
  };

  # Packages
  environment.systemPackages = with pkgs; [
    # Basic stuff
    htop
    git
    tree

    # Other utilities
    tealdeer
    bat
  ];
}
