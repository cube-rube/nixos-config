{ config, ... }: {
  flake.modules.hjem.desktop = config.flake.modules.hjem.social;
  flake.modules.hjem.social.imports = [
    config.flake.modules.hjem.telegram
    config.flake.modules.hjem.discord
    config.flake.modules.hjem.cinny
  ];

  flake.modules.hjem.telegram =
    { lib, pkgs, ... }:
    let
      inherit (lib.lists) singleton;
    in
    {
      packages = singleton pkgs.ayugram-desktop;
    };

  flake.modules.hjem.discord =
    { lib, pkgs, ... }:
    let
      inherit (lib.lists) singleton;
    in
    {
      packages = singleton pkgs.vesktop;
      xdg.config.files."vesktop/settings/settings.json".generator = lib.generators.toJSON { };
      xdg.config.files."vesktop/settings/settings.json".value = {
        plugins = {
          VolumeBooster.enabled = true;
          BetterGifPicker.enabled = true;
          Decor.enabled = true;
          FavouriteGifSearch.enabled = true;
          FakeNitro.enabled = true;
        };
      };
    };

  flake.modules.hjem.cinny =
    { lib, pkgs, ... }:
    let
      inherit (lib.lists) singleton;
    in
    {
      packages = singleton pkgs.cinny-desktop;
    };
}
