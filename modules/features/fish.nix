{
  flake.nixosModules.fish = _: {
    programs.fish.enable = true;
  };

  flake.homeModules.fish = { pkgs, ... }: {
    home.packages = with pkgs; [
      krabby
    ];

    programs.fish = {
      enable = true;
      shellInit = "set fish_greeting";
      interactiveShellInit = "fish_vi_key_bindings";
      # there's no 'interactiveShellInitLast' so we have to check manually
      shellInitLast = "status is-interactive; and begin krabby random --no-title --padding-left 5; end";
      shellAliases = {
        vi = "nvim";
        vim = "nvim";

        bat = "bat --theme=\"Catppuccin Mocha\"";
        cat = "bat --theme=\"Catppuccin Mocha\"";

        nfu = "sudo nix flake update --flake ~/nixii/";
        nrs = "sudo nixos-rebuild switch --flake ~/nixii/";
      };
    };
  };
}
