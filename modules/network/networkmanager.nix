{ config, ... }: {
  flake.modules.nixos.network = config.flake.modules.nixos.networkmanager;
  flake.modules.nixos.networkmanager =
    { config, lib, ... }:
    let
      inherit (lib.attrsets) filterAttrs attrNames;
      inherit (lib.trivial) const;
    in
    {
      networking.networkmanager.enable = true;
      networking.networkmanager.logLevel = "INFO";
      networking.dhcpcd.enable = false;
      users.groups.networkmanager.members =
        config.users.users |> filterAttrs (const <| (user: user.enable && user.isNormalUser)) |> attrNames;
    };
}
