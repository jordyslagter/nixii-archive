{
  flake.nixosModules.caps2esc = { pkgs, ... }: {
    services.interception-tools = {
      enable = true;
      plugins = with pkgs; [
        interception-tools-plugins.caps2esc
      ];
    };
  };
}
