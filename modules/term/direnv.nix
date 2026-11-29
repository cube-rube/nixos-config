{ config, ... }: {
  flake.modules.hjem.term = config.flake.modules.hjem.direnv;
  flake.modules.hjem.direnv =
    {
      lib,
      pkgs,
      ...
    }:
    let
      inherit (lib.modules) mkBefore;
      inherit (lib.meta) getExe;
    in
    {
      packages = [
        pkgs.direnv
        pkgs.nix-direnv
      ];

      xdg.config.files."direnv/direnv.toml".generator = (pkgs.formats.toml { }).generate "direnv.toml";
      xdg.config.files."direnv/direnv.toml".value = {
        global = {
          strict_env = true;
          warn_timeout = 0;
        };
      };

      xdg.config.files."nushell/config.nu".text = mkBefore /* nu */ ''
        source ${
          pkgs.writeText "direnv-hook.nu" /* nu */ ''
            $env.config.hooks.pre_prompt ++= [
              {
                let direnv_env = (
                  ${getExe pkgs.direnv} export json e> /dev/stderr
                  | complete
                  | get stdout
                  | from json --strict
                  | default {}
                )

                for key in ($direnv_env | columns) {
                  if ($direnv_env | get $key) == null {
                    hide-env --ignore-errors $key
                  }
                }

                $direnv_env
                | items {|key, value| return [ $key $value ]}
                | where {|pair| $pair.1 != null}
                | into record
                | load-env
              }
            ]
          ''
        };
      '';
    };
}
