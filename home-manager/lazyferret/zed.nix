{ ... }: {
  # Zed editor (IDE) configuration.
  programs.zed-editor = {
    enable = true;
    userSettings = {
      agent = {
        button = true;
        favorite_models = [

        ];
        model_parameters = [

        ];
      };
      restore_on_startup = "empty_tab";
      cli_default_open_behavior = "new_window";
      git_panel = {
        dock = "left";
      };
      collaboration_panel = {
        button = false;
      };
      outline_panel = {
        button = true;
        dock = "left";
      };
      project_panel = {
        dock = "left";
      };
      format_on_save = "off";
      autosave = {
        after_delay = {
          milliseconds = 1000;
        };
      };
      title_bar = {
        show_sign_in = false;
      };
      tab_size = 2;
      disable_ai = true;
      icon_theme = {
        mode = "system";
        light = "Zed (Default)";
        dark = "Colored Zed Icons Theme Dark";
      };
      ui_font_size = 16;
      buffer_font_size = 15;
      theme = {
        mode = "system";
        light = "One Light";
        dark = "Catppuccin Mocha";
      };
      use_podman = true;
    };

    extensions = [
      "catppuccin"
      "git-firefly"
      "html"
      "neocmake"
      "nix"
    ];
  };

}
