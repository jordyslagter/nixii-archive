{ inputs, ... }:

{
  flake.nixosModules.noctalia = _: {
    # https://docs.noctalia.dev/noctalia/getting-started/nixos/
    networking.networkmanager.enable = true;
    hardware.bluetooth.enable = true;
    services.power-profiles-daemon.enable = true;
    services.upower.enable = true;
  };

  flake.homeModules.noctalia =
    { pkgs, ... }:
    {
      imports = [
        inputs.noctalia.homeModules.default
      ];

      programs.noctalia = {
        enable = true;
        systemd.enable = true;

        settings = {
          shell = {
            corner_radius_scale = 0.5;
            telemetry_enabled = false;
            setup_wizard_enabled = false;
            polkit_agent = true;
            launch_apps_as_systemd_services = true;

            # disable the shadow globally
            shadow.alpha = 0.0;
          };

          theme = {
            mode = "dark";
            source = "builtin";
            builtin = "Catppuccin";
          };

          wallpaper = {
            enabled = true;
            fill_mode = "crop";
            directory = "/home/loonii/Wallpapers";
            default.path = "/home/loonii/Wallpapers/wallpaper.png";
          };

          bar.default = {
            radius = 0;
            margin_ends = 0;

            background_opacity = 0.9;

            start = [
              "workspaces"
            ];
            center = [ "clock" ];
            end = [
              "tray"
              "notifications"
              "clipboard"
              "volume"
              "brightness"
              "battery"
              "session"
            ];
          };

          # https://docs.noctalia.dev/noctalia/desktop/wallpaper/?section=backdrop#backdrop
          backdrop = {
            enabled = true;
            blur_intensity = 0.5;
            tint_intensity = 0.3;
          };

          dock.enabled = false;
        };
      };
    };
}
