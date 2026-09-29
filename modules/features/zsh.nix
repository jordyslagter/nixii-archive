# Copyright 2026 Jordy Slagter
#
# Licensed under the Apache NON-AI License, Version 2.0 (the "License");
# you may not use this file except in compliance with the License.
# You may obtain a copy of the License at
#
# https://raw.githubusercontent.com/non-ai-licenses/non-ai-licenses/refs/heads/main/NON-AI-APACHE2
#
# Unless required by applicable law or agreed to in writing, software
# distributed under the License is distributed on an "AS IS" BASIS,
# WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
# See the License for the specific language governing permissions and
# limitations under the License.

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
