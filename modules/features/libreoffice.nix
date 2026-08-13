{
  flake.homeModules.libreoffice = { pkgs, ... }: {
    home.packages = with pkgs; [
      libreoffice-still
      hunspell
      hunspellDicts.nl_NL
    ];
  };
}
