{ config, ... }: {
  flake.modules.hjem.term.imports = [
    config.flake.modules.hjem.git
    config.flake.modules.hjem.jujutsu
  ];

  flake.modules.hjem.git =
    { lib, pkgs, ... }:
    let
      inherit (lib.meta) getExe;
    in
    {
      packages = [
        pkgs.lazygit
        pkgs.mergiraf
        pkgs.difftastic
      ];

      programs.git = {
        enable = true;
        package = pkgs.gitMinimal;

        integrations.difftastic.enable = true;

        settings = {
          user.name = "Cuberub";
          user.email = "111195474+cube-rube@users.noreply.github.com";

          init.defaultBranch = "main";
          merge.conflictStyle = "diff3";

          url."ssh://git@github.com/".insteadOf = "https://github.com/";
        };
      };

      # xdg.config.files."lazygit/config.yml".generator = lib.generators.toYAML { };
      # xdg.config.files."lazygit/config.yml".value = {
      #   git.diffRenderers = [
      #     { command = "difft --color=always"; }
      #   ];
      # };

      programs.nushell.aliases = {
        lg = getExe pkgs.lazygit;
      };
    };

  flake.modules.hjem.jujutsu =
    { pkgs, ... }:
    {
      packages = [
        pkgs.jujutsu
        pkgs.jjui
        pkgs.watchman
      ];

      xdg.config.files."jj/config.toml".generator = (pkgs.formats.toml { }).generate "jj-config.toml";
      xdg.config.files."jj/config.toml".value = {
        user.name = "Cuberub";
        user.email = "111195474+cube-rube@users.noreply.github.com";

        fsmonitor.backend = "watchman";
        fsmonitor.watchman.register-snapshot-trigger = true;
      };
    };
}
