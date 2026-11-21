{
  flake.modules.nixos.boinc =
    { config, lib, ... }:
    let
      inherit (lib.attrsets) filterAttrs attrNames;
      inherit (lib.trivial) const;
    in
    {
      services.boinc.enable = true;

      users.groups.boinc.members =
        config.users.users |> filterAttrs (const <| (user: user.enable && user.isNormalUser)) |> attrNames;
    };
}
