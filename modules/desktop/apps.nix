{ config, ... }: {
  flake.modules.nixos.desktop = config.flake.modules.nixos.apps;
  flake.modules.nixos.apps =
    { pkgs, ... }:
    let
      tex = pkgs.texliveMedium.withPackages (
        ps: with ps; [
          dvisvgm
          dvipng
          wrapfig
          amsmath
          ulem
          hyperref
          capt-of
          xelatex-dev
        ]
      );
    in
    {
      environment.systemPackages = [
        pkgs.webcamoid
        pkgs.aseprite
        pkgs.mpv
        pkgs.qbittorrent-enhanced
        pkgs.obsidian
        pkgs.spotify
        pkgs.haruna
        tex
        pkgs.typst
        pkgs.sioyek
        pkgs.easyeffects
        pkgs.cpu-x
        pkgs.obs-studio
        (pkgs.orca-c.overrideAttrs (_old: {
          version = "unstable-2025-04-15";
          src = pkgs.fetchgit {
            url = "https://git.sr.ht/~rabbits/orca";
            rev = "9ec55aa88d5a3abab58ef229aeecaaccaab8f517";
            sha256 = "sha256-HC6V1w/KN1Zerl2ferVQcbx11V4+nRhCi7Z/EV/4Osk=";
          };
        }))

        pkgs.davinci-resolve
        pkgs.audacity
        pkgs.cables
        pkgs.krita
        pkgs.blockbench

        # pkgs.jetbrains.idea
        # pkgs.jetbrains.pycharm
        pkgs.zed-editor

        pkgs.libreoffice-qt-stable
        pkgs.hunspell
        pkgs.hunspellDicts.en_US-large
        pkgs.hunspellDicts.ru_RU
        pkgs.hyphenDicts.en_US
        pkgs.hyphenDicts.ru_RU

        pkgs.kdePackages.kcalc
        pkgs.kdePackages.kdenlive
        pkgs.kdePackages.dolphin
        pkgs.kdePackages.kdegraphics-thumbnailers
        pkgs.djvulibre
      ];
      fonts.packages = [
        pkgs.noto-fonts
        pkgs.noto-fonts-cjk-sans
        pkgs.noto-fonts-color-emoji
        pkgs.liberation_ttf
        pkgs.nerd-fonts.fira-code
      ];
      fonts.enableDefaultPackages = true;
    };
}
