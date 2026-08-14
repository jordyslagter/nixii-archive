{
  flake.homeModules.wallpaper = _: {
    home.file.".config/wallpaper.png".source = builtins.toString ./wallpaper.png;
    home.file.".config/wallpaper2.png".source = builtins.toString ./wallpaper2.png;
  };
}
