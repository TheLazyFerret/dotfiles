{ pkgs, config, ... }: 

{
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

  # Common packages
  environment.systemPackages = with pkgs; [
    # Basic stuff
    htop
    vim
    git
    tree

    # Other utilities
    tealdeer
    bat
  ];
}
