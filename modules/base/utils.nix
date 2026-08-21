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
