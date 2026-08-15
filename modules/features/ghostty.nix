{
  flake.homeModules.ghostty = _: {
    programs.ghostty = {
      enable = true;
      enableZshIntegration = true;
      settings = {
        theme = "Catppuccin Mocha";
        background-opacity = 0.9;
        # don't ask for confirmation on closing a window
        confirm-close-surface = false;
        # make ghostty always open in home
        # https://github.com/ghostty-org/ghostty/discussions/8940
        gtk-single-instance = false;
      };
    };
  };
}
