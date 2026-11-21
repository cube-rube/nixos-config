{
  flake.modules.nixos.nvidia =
    { config, pkgs, ... }:
    let
      nvidiaSettings = pkgs.symlinkJoin {
        name = "nvidia-settings";
        paths = [ config.hardware.nvidia.package.settings ];

        nativeBuildInputs = [ pkgs.makeWrapper ];

        postBuild = ''
          wrapProgram "$out/bin/nvidia-settings" \
            --append-flags '--config="$XDG_CONFIG_HOME/nvidia/settings"'
        '';
      };
    in
    {
      hardware.nvidia = {
        modesetting.enable = true;
        powerManagement.enable = true;
        open = false; # old gpu
        nvidiaSettings = false;
        package = config.boot.kernelPackages.nvidiaPackages.legacy_580;
      };

      services.xserver.videoDrivers = [ "nvidia" ];
      environment.systemPackages = [ nvidiaSettings ];

      nixpkgs = {
        config.allowUnfree = true;
      };
    };
}
