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
      };
    };
  };
}
