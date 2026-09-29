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

# https://github.com/sodiboo/niri-flake/blob/main/docs.md
{ inputs, ... }:

{
  flake.nixosModules.niri =
    { pkgs, ... }:
    {
      environment.systemPackages = with pkgs; [
        xwayland-satellite
      ];

      security.polkit.enable = true; # polkit
      services.gnome.gnome-keyring.enable = true; # secret service

      # this needs to be here to be available in the display manager, but all
      # configuration should be done below in flake.homeModules.niri
      programs.niri.enable = true;

      xdg.portal = {
        enable = true;

        extraPortals = with pkgs; [
          xdg-desktop-portal-gnome
        ];

        # https://wiki.nixos.org/wiki/Niri
        config.niri = {
          "org.freedesktop.impl.portal.FileChooser" = [ "gtk" ]; # "gtk" or "kde"
        };
      };
    };

  flake.homeModules.niri =
    { lib, pkgs, ... }:
    {
      imports = [
        inputs.niri-flake.homeModules.niri
      ];

      programs.niri = {
        enable = true;

        settings =
          let
            theme = {
              # https://github.com/catppuccin/catppuccin/blob/main/docs/style-guide.md
              # https://catppuccin.com/palette/
              activeBorder = "#b4befe";
              inactiveBorder = "#6c7086";
              bellBorder = "#f9e2af";
            };
          in
          {
            xwayland-satellite.path = lib.getExe pkgs.xwayland-satellite;

            window-rules = [
              # https://docs.noctalia.dev/noctalia/compositor-settings/niri/?section=compositor-settings#compositor-settings
              {
                geometry-corner-radius = {
                  top-left = 5.0;
                  top-right = 5.0;
                  bottom-left = 5.0;
                  bottom-right = 5.0;
                };

                clip-to-geometry = true;
              }
              {
                matches = [
                  {
                    app-id = "dev.noctalia.Noctalia";
                  }
                ];
                open-floating = true;
                default-column-width.fixed = 1080;
                default-window-height.fixed = 920;
              }
            ];

            debug = {
              # https://docs.noctalia.dev/noctalia/compositor-settings/niri/?section=compositor-settings#compositor-settings
              honor-xdg-activation-with-invalid-serial = [ ];
            };

            layer-rules = [
              # https://docs.noctalia.dev/noctalia/compositor-settings/niri/?section=option-1-blurred-overview-wallpaper#option-1-blurred-overview-wallpaper
              {
                matches = [
                  {
                    namespace = "^noctalia-backdrop";
                  }
                ];
                place-within-backdrop = true;
              }
            ];

            prefer-no-csd = true;

            input = {
              keyboard = {
                xkb.layout = "us";
                # enable numlock by default
                numlock = true;
              };

              focus-follows-mouse = {
                enable = true;
                max-scroll-amount = "0%";
              };
            };

            layout = {
              gaps = 10;

              preset-column-widths = [
                { proportion = 0.33333; }
                { proportion = 0.5; }
                { proportion = 0.666667; }
              ];

              default-column-width.proportion = 0.5;

              focus-ring.enable = false;
              border = {
                enable = true;

                width = 1;

                active.color = theme.activeBorder;
                inactive.color = theme.inactiveBorder;
                urgent.color = theme.bellBorder;
              };
            };

            # don't need this because noctalia activates as systemd
            # spawn-at-startup = [
            #   { argv = [ "noctalia" ]; }
            # ];

            hotkey-overlay.skip-at-startup = true;

            binds = {
              "Mod+Shift+Slash".action.show-hotkey-overlay = [ ];
              "Mod+Return".action.spawn = lib.getExe pkgs.ghostty;
              # can't use lib.getExe here as it would launch the one without the home manager profile
              "Mod+B".action.spawn = "firefox";

              # https://docs.noctalia.dev/noctalia/compositor-settings/niri/?section=ipc-keybinds#ipc-keybinds
              "Mod+Space".action.spawn-sh = [ "noctalia msg panel-toggle launcher" ];

              # standard media key support, noctalia works with wpctl so no
              # reason to lock it into noctalia's api
              "XF86AudioRaiseVolume" = {
                allow-when-locked = true;
                action.spawn-sh = [
                  "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1+ -l 1.0"
                ];
              };
              "XF86AudioLowerVolume" = {
                allow-when-locked = true;
                action.spawn-sh = [
                  "wpctl set-volume @DEFAULT_AUDIO_SINK@ 0.1-"
                ];
              };
              "XF86AudioMute" = {
                allow-when-locked = true;
                action.spawn-sh = [
                  "wpctl set-mute @DEFAULT_AUDIO_SINK@ toggle"
                ];
              };
              "XF86AudioPlay" = {
                allow-when-locked = true;
                action.spawn-sh = [
                  "playerctl play-pause"
                ];
              };
              "XF86AudioPause" = {
                allow-when-locked = true;
                action.spawn-sh = [
                  "playerctl play-pause"
                ];
              };
              "XF86AudioStop" = {
                allow-when-locked = true;
                action.spawn-sh = [
                  "playerctl stop"
                ];
              };
              "XF86AudioPrev" = {
                allow-when-locked = true;
                action.spawn-sh = [
                  "playerctl previous"
                ];
              };
              "XF86AudioNext" = {
                allow-when-locked = true;
                action.spawn-sh = [
                  "playerctl next"
                ];
              };

              # standard brightness key support
              "XF86MonBrightnessUp" = {
                allow-when-locked = true;
                action.spawn = [
                  "brightnessctl"
                  "--class=backlight"
                  "set"
                  "+10%"
                ];
              };
              "XF86MonBrightnessDown" = {
                allow-when-locked = true;
                action.spawn = [
                  "brightnessctl"
                  "--class=backlight"
                  "set"
                  "10%-"
                ];
              };

              "Mod+O" = {
                repeat = false;
                action.toggle-overview = [ ];
              };

              "Mod+W".action.close-window = [ ];

              # navigation (arrows)
              "Mod+Left".action.focus-column-left = [ ];
              "Mod+Down".action.focus-window-down = [ ];
              "Mod+Up".action.focus-window-up = [ ];
              "Mod+Right".action.focus-column-right = [ ];
              # navigation (vim)
              "Mod+H".action.focus-column-left = [ ];
              "Mod+J".action.focus-window-down = [ ];
              "Mod+K".action.focus-window-up = [ ];
              "Mod+L".action.focus-column-right = [ ];

              # window movement (arrows)
              "Mod+Shift+Left".action.move-column-left = [ ];
              "Mod+Shift+Down".action.move-window-down = [ ];
              "Mod+Shift+Up".action.move-window-up = [ ];
              "Mod+Shift+Right".action.move-column-right = [ ];
              # window movement (vim)
              "Mod+Shift+H".action.move-column-left = [ ];
              "Mod+Shift+J".action.move-window-down = [ ];
              "Mod+Shift+K".action.move-window-up = [ ];
              "Mod+Shift+L".action.move-column-right = [ ];

              "Mod+Home".action.focus-column-first = [ ];
              "Mod+End".action.focus-column-last = [ ];
              "Mod+Shift+Home".action.move-column-to-first = [ ];
              "Mod+Shift+End".action.move-column-to-last = [ ];

              "Mod+Page_Down".action.focus-workspace-down = [ ];
              "Mod+Page_Up".action.focus-workspace-up = [ ];
              "Mod+D".action.focus-workspace-down = [ ];
              "Mod+U".action.focus-workspace-up = [ ];

              "Mod+Shift+Page_Down".action.move-column-to-workspace-down = [ ];
              "Mod+Shift+Page_Up".action.move-column-to-workspace-up = [ ];
              "Mod+Shift+U".action.move-column-to-workspace-down = [ ];
              "Mod+Shift+I".action.move-column-to-workspace-up = [ ];

              "Mod+Ctrl+Page_Down".action.move-workspace-down = [ ];
              "Mod+Ctrl+Page_Up".action.move-workspace-up = [ ];
              "Mod+Ctrl+U".action.move-workspace-down = [ ];
              "Mod+Ctrl+I".action.move-workspace-up = [ ];

              "Mod+WheelScrollDown" = {
                cooldown-ms = 150;
                action.focus-workspace-down = [ ];
              };
              "Mod+WheelScrollUp" = {
                cooldown-ms = 150;
                action.focus-workspace-up = [ ];
              };
              "Mod+Shift+WheelScrollDown" = {
                cooldown-ms = 150;
                action.move-column-to-workspace-down = [ ];
              };
              "Mod+Shift+WheelScrollUp" = {
                cooldown-ms = 150;
                action.move-column-to-workspace-up = [ ];
              };

              "Mod+WheelScrollRight".action.focus-column-right = [ ];
              "Mod+WheelScrollLeft".action.focus-column-left = [ ];
              "Mod+Shift+WheelScrollRight".action.move-column-right = [ ];
              "Mod+Shift+WheelScrollLeft".action.move-column-left = [ ];

              # horizontal scrolling replication
              "Mod+Ctrl+WheelScrollDown".action.focus-column-right = [ ];
              "Mod+Ctrl+WheelScrollUp".action.focus-column-left = [ ];
              "Mod+Ctrl+Shift+WheelScrollDown".action.move-column-right = [ ];
              "Mod+Ctrl+Shift+WheelScrollUp".action.move-column-left = [ ];

              # workspace switching
              "Mod+1".action.focus-workspace = 1;
              "Mod+2".action.focus-workspace = 2;
              "Mod+3".action.focus-workspace = 3;
              "Mod+4".action.focus-workspace = 4;
              "Mod+5".action.focus-workspace = 5;
              "Mod+6".action.focus-workspace = 6;
              "Mod+7".action.focus-workspace = 7;
              "Mod+8".action.focus-workspace = 8;
              "Mod+9".action.focus-workspace = 9;
              "Mod+Shift+1".action.move-column-to-workspace = 1;
              "Mod+Shift+2".action.move-column-to-workspace = 2;
              "Mod+Shift+3".action.move-column-to-workspace = 3;
              "Mod+Shift+4".action.move-column-to-workspace = 4;
              "Mod+Shift+5".action.move-column-to-workspace = 5;
              "Mod+Shift+6".action.move-column-to-workspace = 6;
              "Mod+Shift+7".action.move-column-to-workspace = 7;
              "Mod+Shift+8".action.move-column-to-workspace = 8;
              "Mod+Shift+9".action.move-column-to-workspace = 9;

              "Mod+BracketLeft".action.consume-window-into-column = [ ];
              "Mod+BracketRight".action.expel-window-from-column = [ ];

              "Mod+Comma".action.consume-or-expel-window-left = [ ];
              "Mod+Period".action.consume-or-expel-window-right = [ ];

              "Mod+R".action.switch-preset-column-width = [ ];
              "Mod+Shift+R".action.switch-preset-column-width-back = [ ];

              "Mod+Ctrl+Shift+R".action.switch-preset-window-height = [ ];
              "Mod+Ctrl+R".action.reset-window-height = [ ];

              "Mod+F".action.maximize-column = [ ];
              "Mod+Shift+F".action.fullscreen-window = [ ];

              #"Mod+M".action.maximize-window-to-edges = [ ];

              "Mod+Ctrl+F".action.expand-column-to-available-width = [ ];

              "Mod+C".action.center-column = [ ];

              "Mod+Ctrl+C".action.center-visible-columns = [ ];

              "Mod+Minus".action.set-window-width = "-10%";
              "Mod+Equal".action.set-window-width = "+10%";

              "Mod+Shift+Minus".action.set-window-height = "-10%";
              "Mod+Shift+Equal".action.set-window-height = "+10%";

              "Mod+V".action.toggle-window-floating = [ ];
              "Mod+Shift+V".action.switch-focus-between-floating-and-tiling = [ ];

              # changed to T, as W is already used for closing windows
              "Mod+T".action.toggle-column-tabbed-display = [ ];

              "Print".action.screenshot = [ ];
              "Ctrl+Print".action.screenshot-screen = [ ];
              "Alt+Print".action.screenshot-window = [ ];

              "Mod+Escape" = {
                allow-inhibiting = false;
                action.toggle-keyboard-shortcuts-inhibit = [ ];
              };

              "Mod+Shift+E".action.quit = [ ];
              "Ctrl+Alt+Delete".action.quit = [ ];

              "Mod+Shift+P".action.power-off-monitors = [ ];
            };
          };
      };
    };
}
