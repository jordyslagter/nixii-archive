{
  flake.nixosModules.plymouth = _: {
    # https://wiki.nixos.org/wiki/Plymouth
    boot = {
      plymouth = {
        enable = true;
        theme = "spinner";
      };

      # Enable "Silent boot"
      consoleLogLevel = 3;
      initrd.verbose = false;
      kernelParams = [
        "quiet"
        "rd.udev.log_level=3"
        "rd.systemd.show_status=auto"
      ];
    };
  };
}
