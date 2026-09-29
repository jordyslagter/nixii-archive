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
  flake.nixosModules.base =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        # 7zip cli
        _7zz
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
        tmux
        vim
        yazi
      ];
    };

  flake.homeModules.base = { pkgs, ... }: {
    programs = {
      fzf = {
        enable = true;
        enableZshIntegration = true;
        tmux.enableShellIntegration = true;
      };

      tmux = {
        enable = true;
        mouse = true;
        keyMode = "vi";
        plugins = with pkgs.tmuxPlugins; [
          catppuccin
          sensible
          vim-tmux-navigator
        ];
        # 24-hour clock
        clock24 = true;

        extraConfig = ''
          set -g @catppuccin_flavor "mocha"

          # restore C-l clear screen functionality by binding it to leader C-l
          bind C-l send-keys 'C-l'
          # restore C-\\ SIGQUIT functionality by binding it to leader C-\\
          bind C-\\ send-keys 'C-\'

          # use current path for new windows
          bind '"' split-window -v -c "#{pane_current_path}"
          bind % split-window -h -c "#{pane_current_path}"

          # disable confirmation on killing windows/panes
          bind-key & kill-window
          bind-key x kill-pane
        '';
      };

      yazi = {
        enable = true;
        enableZshIntegration = true;

        settings.mgr.show_hidden = true;
      };
    };
  };
}
