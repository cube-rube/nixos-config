{ config, ... }: {
  flake.modules.nixos.desktop = config.flake.modules.nixos.wine;
  flake.modules.nixos.wine =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        pkgs.bottles
        # (pkgs.bottles.override {
        #   # Intercept buildFHSEnv to modify target packages
        #   buildFHSEnv =
        #     args:
        #     pkgs.buildFHSEnv (
        #       args
        #       // {
        #         multiPkgs =
        #           envPkgs:
        #           let
        #             # Fetch original package list
        #             originalPkgs = args.multiPkgs envPkgs;

        #             # Disable tests for openldap
        #             customLdap = envPkgs.openldap.overrideAttrs (_: {
        #               doCheck = false;
        #             });
        #           in
        #           # Replace broken openldap with the custom one
        #           builtins.filter (p: (p.pname or "") != "openldap") originalPkgs ++ [ customLdap ];
        #       }
        #     );
        # })
      ];
      programs.appimage.enable = true;
    };
}
