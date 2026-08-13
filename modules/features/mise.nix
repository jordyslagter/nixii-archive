{
  flake.homeModules.mise = _: {
    # mise needs gpg to verify packages
    programs.gpg.enable = true;
    programs.mise = {
      enable = true;
      enableFishIntegration = true;
    };
  };
}
