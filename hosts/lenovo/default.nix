{config, inputs, ... }:
{
  flake.nixosConfigurations.lenovo =
    inputs.nixpkgs.lib.nixosSystem {
      modules = [
        config.flake.modules.nixos.laptop
        {
          imports = [
            ./_hw-config.nix
          ];
          networking.hostName = "lenovo";
          networking.wireless.enable = true;
          powerManagement.enable = true;

          boot.zswap.enable = true;
          boot.kernel.sysctl."vm.swappiness" = 100;

          boot.loader.grub.enable = true;
          boot.loader.grub.device = "/dev/sda";
          boot.loader.grub.useOSProber = true;

          hardware.facter = {
            enable = true;
            reportPath = ./facter.json;
          };

          hardware.enableAllFirmware = true;

          users.users.cuberub = {
            isNormalUser = true;
            description = "cuberub";
            extraGroups = [
              "wheel"
            ];
          };
          hjem.users.cuberub = {};

          nixpkgs.hostPlatform = "x86_64-linux";
          system.stateVersion = "25.05";
        }
      ];
    };
}
