{ self, config, ... }:
{
  flake.modules.nixos.core = config.flake.modules.nixos.nix;
  flake.modules.nixos.nix =
    { pkgs, ... }:
    {
      environment.systemPackages = [
        pkgs.rom
        pkgs.dix
      ];

      nix.settings = {
        extra-substituters = [
          "https://nix-community.cachix.org/"
        ];
        extra-trusted-public-keys = [
          "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
        ];
        experimental-features = [
          "flakes"
          "nix-command"
          "pipe-operators"
          "cgroups"
        ];
        trusted-users = [
          "root"
          "@wheel"
        ];
        show-trace = true;
        use-xdg-base-directories = true;
        use-cgroups = true;
      };

      nix.optimise.automatic = true;

      programs.nh = {
        enable = true;
        clean.enable = true;
        clean.extraArgs = "--keep 5 --keep-since 3d";
        clean.dates = "weekly";
      };
    };
}
