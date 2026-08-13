{
  flake.homeModules.ghostty = _: {
    programs.ghostty = {
      enable = true;
      enableFishIntegration = true;
      settings = {
        theme = "Catppuccin Mocha";
        background-opacity = 0.9;
      };
    };
  };
}
