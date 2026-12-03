{ config, pkgs, ... }: {
  # Basic information for home manager.
  home.username = "lazyferret";
  home.homeDirectory = "/home/lazyferret";

  # Version when it was installed.
  home.stateVersion = "26.11";

  # Let home manager manage itself.
  programs.home-manager.enable = true;

}
