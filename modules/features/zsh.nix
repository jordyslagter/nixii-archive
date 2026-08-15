{
  flake.nixosModules.zsh = { pkgs, ... }: {
    programs.zsh.enable = true;
  };

  flake.homeModules.zsh = { pkgs, ... }: {
    home.packages = with pkgs; [
      krabby
    ];

    programs = {
      zsh = {
        enable = true;
        enableCompletion = true;
        autosuggestion.enable = true;
        syntaxHighlighting.enable = true;
        initContent = "bindkey -v; krabby random --no-title --padding-left 5";

        shellAliases = {
          vi = "nvim";
          vim = "nvim";

          bat = "bat --theme=\"Catppuccin Mocha\"";
          cat = "bat --theme=\"Catppuccin Mocha\"";

          nfu = "sudo nix flake update --flake ~/nixii/";
          nrs = "sudo nixos-rebuild switch --flake ~/nixii/";
        };
      };

      zoxide = {
        enable = true;
        enableZshIntegration = true;
        options = [
          "--cmd"
          "cd"
        ];
      };

      starship = {
        enable = true;
        enableZshIntegration = true;

        settings = {
          add_newline = false;
          line_break.disabled = true;
        };
      };
    };
  };
}
