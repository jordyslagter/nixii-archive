{
  flake.nixosModules.base =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        bat
        fd
        ffmpeg
        fzf
        gcc
        git
        gnupg
        htop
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
