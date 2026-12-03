{ username, ... }: {
  # Standalone configuration modules.
  imports = [
    ./shell.nix
    ./programs.nix
    ./vim.nix
    ./micro.nix
    ./zed.nix
  ];
  
  # Basic information for home manager.
  home.username = "${username}";
  home.homeDirectory = "/home/${username}";

  # Version when it was installed.
  home.stateVersion = "26.11";

  # Self configuration.
  programs.home-manager.enable = true;

  # Git configuration.
  programs.git = {
    enable = true;
    settings.user = {
      name = "TheLazyFerret";
      email = "150300262+TheLazyFerret@users.noreply.github.com";
    };
  };

}
