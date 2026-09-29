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
