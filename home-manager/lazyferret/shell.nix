{ ... }: {
  # Zsh configuration.
  programs.zsh = {
    enable = true;
    enableCompletion = true;
    autosuggestion.enable = true;
    syntaxHighlighting.enable = true;
    setOptions = [
      "NO_MATCH"
      "NO_AUTOCD"
      "NO_BEEP"
    ];
    defaultKeymap = "viins";
    history = {
      path = "$HOME/.histfile";
      size = 1000;
    };
    shellAliases = {};
  };

  # Starship configuration (cool prompt).
  programs.starship = {
    enable = true;
    enableZshIntegration = true;
  };

  # Direnv for easy switch between dev environments.
  programs.direnv = {
    enable = true;
    enableZshIntegration = true;
    silent = true;
  };
}
