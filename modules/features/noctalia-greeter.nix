{ inputs, ... }:

{
  flake.nixosModules.noctalia-greeter = _: {
    imports = [
      inputs.noctalia-greeter.nixosModules.default
    ];

    programs.noctalia-greeter = {
      enable = true;

      # Optional configuration
      #greeter-args = "";
      # Full declarative greeter.toml (overwritten on each activation).
      # See examples/greeter.toml for every key (appearance.palette, output, …).
      settings = {
        session.default = "niri";
        user.default = "loonii";

        appearance = {
          scheme = "Catppuccin";
          hide_logo = true;
          theme_mode = "dark";
          corner_radius_scale = 0.5;
        };

        keyboard = {
          layout = "us";
          # enable numlock by default
          numlock = true;
        };
      };
    };
  };
}
