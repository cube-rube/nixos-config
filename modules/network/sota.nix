{ config, inputs, ... }: {
  flake.modules.nixos.network = config.flake.modules.nixos.sota;
  flake.modules.nixos.sota =
    { lib, pkgs, ... }:
    let
      inherit (lib.lists) singleton;
      sotaPkg = inputs.sota-connect.packages.${pkgs.stdenv.hostPlatform.system}.default;
      sotaWrapped = sotaPkg.overrideAttrs (old: {
        appendRunpaths = (old.appendRunpaths or [ ]) ++ [ "${placeholder "out"}/lib/sota-connect/lib" ];

        postFixup = (old.postFixup or "") + ''
          rm -f "$out/bin/sotavpn"

          makeWrapper \
            "$out/lib/sota-connect/sotavpn" \
            "$out/bin/sotavpn" \
            --set GDK_BACKEND x11
        '';
      });

    in
    {
      imports = singleton inputs.sota-connect.nixosModules.default;
      services.sota-connect = {
        enable = true;
        users = [ "cuberub" ];
        package = sotaWrapped;
      };
    };
}
