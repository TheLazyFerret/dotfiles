{ ... }: {
  # Vim configuration
  programs.vim = {
    enable = true;
    defaultEditor = true;
    extraConfig = ''
      set nocompatible
      set number
      set ruler

      set autoindent
      set smartindent
      set smarttab
      set expandtab
      set softtabstop=2
      set shiftwidth=2

      syntax on
      filetype on
    '';
  };

  # Hide the *useless desktop entries.
  
  xdg.desktopEntries.gvim = {
    name = "gvim";
    noDisplay = true;
  };

  xdg.desktopEntries.vim = {
    name = "vim";
    noDisplay = true;
  };
}
