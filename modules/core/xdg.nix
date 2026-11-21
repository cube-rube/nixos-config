{ config, inputs, ... }:
{
  flake.modules.nixos.core = config.flake.modules.nixos.xdg;
  flake.modules.nixos.xdg = {
    imports = [ inputs.nixdg-ninja.nixosModules.nixdg-ninja ];
    programs.nixdg-ninja = {
      enable = true;
    };
  };
}
