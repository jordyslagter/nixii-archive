{ inputs, ... }:

{
  flake.homeModules.lazyvim = { lib, pkgs, ... }: {
    imports = [
      inputs.lazyvim.homeManagerModules.default
    ];

    # additional functionality for lazyvim
    home.packages = with pkgs; [
      gh
      lazydocker
    ];

    programs = {
      lazygit = {
        enable = true;
        enableZshIntegration = true;

        settings.gui.language = "en";
      };

      lazydocker = {
        enable = true;

        settings.gui.language = "en";
      };
    };

    programs.lazyvim = {
      enable = true;
      pluginSource = "nixpkgs";

      extras = {
        coding.mini-surround = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        editor.mini-files = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        editor.mini-move = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
        lang.nix = {
          enable = true;
          installDependencies = true;
          installRuntimeDependencies = true;
        };
      };

      plugins =
        let
          catppuccinSpec = {
            plugin = "catppuccin/nvim";
            name = "catppuccin";
            opts = {
              flavour = "mocha";
              transparent_background = true;
            };
          };

          # inputs.lazyvim.lib.lazyPlugin generates a lua string, so we need to
          # convert it to lua with lib.generators.mkLuaInline
          catppuccin = lib.generators.mkLuaInline (inputs.lazyvim.lib.lazyPlugin catppuccinSpec);

          # then we need to wrap it in a lua map
          dependencies = lib.generators.mkLuaInline (lib.generators.toLua { } [ catppuccin ]);
        in
        {
          core = inputs.lazyvim.lib.lazyConfig {
            plugin = "LazyVim/LazyVim";
            optional = true;
            inherit dependencies;
            opts = {
              colorscheme = "catppuccin";
            };
          };

          rainbow_delimiters = inputs.lazyvim.lib.lazyConfig {
            plugin = "HiPhish/rainbow-delimiters.nvim";
            lazy = true;
            event = "LazyFile";
          };

          snacks = inputs.lazyvim.lib.lazyConfig {
            plugin = "folke/snacks.nvim";
            optional = true;
            opts = {
              # disables scroll animations
              scroll = {
                enabled = false;
              };
              # enables hidden files in the picker
              picker = {
                sources = {
                  files = {
                    hidden = true;
                  };
                  grep = {
                    hidden = true;
                  };
                  explorer = {
                    hidden = true;
                  };
                };
              };
            };
          };
        };

      extraPackages = with pkgs; [
        # these don't get installed with extras.lang.nix for some reason
        statix # nix lsp
        nixfmt # nix formatter
      ];
    };

    home.sessionVariables = {
      VISUAL = "nvim";
      EDITOR = "nvim";
    };
  };
}
