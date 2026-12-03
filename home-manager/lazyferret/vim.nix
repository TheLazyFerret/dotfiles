{ ... }: {
  # Vim configuration
  programs.vim = {
    enable = true;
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
}
