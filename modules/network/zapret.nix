{ config, inputs, ... }: {
  # flake.modules.nixos.network = config.flake.modules.nixos.zapret;
  flake.modules.nixos.zapret = {
    imports = [ inputs.zapret.nixosModules.default ];
    services.zapret-discord-youtube = {
      enable = true;
      configName = "general(ALT12)";
    };
    nixpkgs.overlays = [
      (_final: prev: {
        fetchurl =
          args:
          if
            (
              args ? url
              && args.url == "https://github.com/bol-van/zapret/releases/download/v72.13/zapret-v72.13.tar.gz"
            )
          then
            prev.fetchurl (
              args
              // {
                hash = "sha256-JcdObF9Ilj+iRMKVXnZpSgfDlEckWgRX4u/cdLMxfmg=";
              }
            )
          else
            prev.fetchurl args;
      })
    ];
  };
}
