{
  description = "Cube Rub's NixOS configuration";

  nixConfig = {
    extra-substituters = [
      "https://nix-community.cachix.org/"
    ];
    extra-trusted-public-keys = [
      "nix-community.cachix.org-1:mB9FSh9qf2dCimDSUo8Zy7bkq5CX+/rkCWyvRCYg3Fs="
    ];
    experimental-features = [
      "flakes"
      "nix-command"
      "pipe-operator"
    ];
    show-trace = true;
    trusted-users = [
      "root"
      "@wheel"
    ];
    use-xdg-base-directories = true;
  };

  outputs =
    { self, ... }@args:
    let
      inputs = (import ./.tack) { overrides = args.tackOverrides or { }; };
    in
    inputs.flake-parts.lib.mkFlake
      {
        inherit inputs self;
      }
      (
        inputs.import-tree [
          ./modules
          ./hosts
          ./flake
          ./packages
        ]
      );
}
