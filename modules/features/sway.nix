{
  flake.nixosModules.sway =
    { pkgs, ... }:
    {
      programs.sway = {
        enable = true;
        xwayland.enable = true;
      };

      environment.systemPackages = with pkgs; [
        rofi
        swaynotificationcenter
        swaybg
        swayidle
        swaylock
      ];

      xdg.portal = {
        enable = true;

        extraPortals = with pkgs; [
          xdg-desktop-portal-wlr
        ];
      };
    };

  flake.homeModules.sway = { lib, ... }: {
    wayland.windowManager.sway = {
      enable = true;
      xwayland = true;

      config = {
        modifier = "Mod4";
        terminal = "ghostty";

        window.titlebar = false;
        gaps.inner = 10;

        bars = [
          {
            position = "top";
          }
        ];

        keybindings = lib.mkOptionDefault {
          "Mod4+w" = "kill";
          "Mod4+d" = "exec rofi -show drun";
          "Mod4+i" = "exec firefox-esr";
        };
      };
    };
  };
}
