{
  flake.nixosModules.libreoffice = { pkgs, ... }: {
    environment.systemPackages = with pkgs; [
      libreoffice-still
      hunspell
      hunspellDicts.nl_NL
    ];
  };
}
