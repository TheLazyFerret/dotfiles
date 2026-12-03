{ ... }: {
  # Micro text editor configuration.
  programs.micro = {
    enable = true;
    settings = {
      colorscheme = "one-dark";
      tabsize = 2;
      tabstospaces = true;
    };
  };
}
