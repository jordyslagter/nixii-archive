{ self, inputs, ... }:

{
  flake.nixosConfigurations.nixii-desktop = inputs.nixpkgs.lib.nixosSystem {
    modules = [
      self.nixosModules.nixii-desktop-configuration
      self.nixosModules.base
      self.nixosModules.homeManager

      self.nixosModules.ly
      self.nixosModules.sway
      self.nixosModules.caps2esc

      self.nixosModules.docker

      {
        home-manager.users.loonii = {
          imports = [
            self.homeModules.base
            self.homeModules.fish
            self.homeModules.sway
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
