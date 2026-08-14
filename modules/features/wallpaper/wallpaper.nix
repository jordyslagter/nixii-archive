{
  flake.homeModules.wallpaper = _: {
    home.file."Wallpapers/wallpaper.png".source = builtins.toString ./wallpaper.png;
  };
}
