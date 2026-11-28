{ pkgs, config, ... }: 

{
  environment.systemPackages = with pkgs; [
    # Basic stuff
    vim
    git
    tree

    # Other utilities
    htop
    tealdeer
  ];
}
