{
  flake.nixosModules.ly = _: {
    services.displayManager.ly.enable = true;
  };
}
