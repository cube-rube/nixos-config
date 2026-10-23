{ config, ... }: {
  flake.modules.nixos.desktop = config.flake.modules.nixos.oom;
  flake.modules.nixos.oom = {
    systemd.oomd = {
      enable = true;
      enableRootSlice = true;
      enableUserSlices = true;

      settings.OOM.DefaultMemoryPressureDurationSec = "20s";
    };
  };
}
