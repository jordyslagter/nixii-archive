{ self, inputs, ... }:

{
  flake.nixosConfigurations.nixii-desktop = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.nixii-desktop-configuration
      self.nixosModules.base
      self.nixosModules.homeManager
      self.nixosModules.zsh

      self.nixosModules.plymouth
      self.nixosModules.noctalia-greeter
      self.nixosModules.niri
      self.nixosModules.noctalia
      self.nixosModules.caps2esc

      self.nixosModules.docker
      self.nixosModules.virtual_machines

      {
        home-manager.users.loonii = {
          imports = [
            self.homeModules.base
            self.homeModules.zsh
            self.homeModules.niri
            self.homeModules.noctalia
            self.homeModules.wallpaper
            self.homeModules.ghostty
            self.homeModules.firefox
            self.homeModules.mise
            self.homeModules.lazyvim
            self.homeModules.libreoffice
          ];

          home.stateVersion = "26.05";
        };
      }
    ];
  };
}
