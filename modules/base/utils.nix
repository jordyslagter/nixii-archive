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
        yazi
      ];
    };

  flake.homeModules.base = _: {
    programs.fzf = {
      enable = true;
      enableZshIntegration = true;
    };

    programs.yazi = {
      enable = true;
      enableZshIntegration = true;

      settings.mgr.show_hidden = true;
    };
  };
}
