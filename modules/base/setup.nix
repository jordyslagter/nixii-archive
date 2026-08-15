{ inputs, ... }:

{
  flake.nixosModules.base = { config, pkgs, ... }: {
    nixpkgs.overlays = [
      inputs.nur.overlays.default
    ];

    # TODO: make locales/timezone an option so that other people can use this
    # config
    time.timeZone = "Europe/Amsterdam";
    i18n.defaultLocale = "nl_NL.UTF-8";

    security.sudo.wheelNeedsPassword = false;

    programs.zsh.enable = true;

    # TODO: make user name an option so that other people can use this config
    users.users.loonii = {
      isNormalUser = true;
      extraGroups = [ "wheel" ];
      shell = pkgs.zsh;
    };

    nix.settings.experimental-features = [
      "nix-command"
      "flakes"
    ];
  };
}
