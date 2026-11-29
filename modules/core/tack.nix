{ config, ... }: {
  flake.modules.nixos.core = config.flake.modules.nixos.tack;
  flake.modules.nixos.tack = {
    programs.tack.enable = true;
  };
}
