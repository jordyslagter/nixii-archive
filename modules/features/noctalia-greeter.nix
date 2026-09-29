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
