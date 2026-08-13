{
  flake.nixosModules.base =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        fd
        ffmpeg
        fzf
        gcc
        git
        gnupg
        imagemagick
        jq
        ripgrep
        vim
      ];
    };

  flake.homeModules.base = _: {
    programs.fzf = {
      enable = true;
      enableFishIntegration = true;
    };
  };
}
