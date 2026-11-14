{ config, ... }:
{
  flake.modules.nixos.core = config.flake.modules.nixos.nix-ld;
  flake.modules.nixos.nix-ld =
    { pkgs, ... }:
    {
      programs.nix-ld.enable = true;
      programs.nix-ld.libraries = [
        # List by default
        pkgs.zlib
        pkgs.zstd
        pkgs.stdenv.cc.cc
        pkgs.curl
        pkgs.openssl
        pkgs.attr
        pkgs.libssh
        pkgs.bzip2
        pkgs.libxml2
        pkgs.acl
        pkgs.libsodium
        pkgs.util-linux
        pkgs.xz
        pkgs.systemd

        # My own additions
        pkgs.libxcomposite
        pkgs.libxtst
        pkgs.libxrandr
        pkgs.libxext
        pkgs.libx11
        pkgs.libxfixes
        pkgs.libGL
        pkgs.libva
        pkgs.pipewire
        pkgs.libxcb
        pkgs.libxdamage
        pkgs.libxshmfence
        pkgs.libxxf86vm
        pkgs.libelf

        # Required
        pkgs.glib

        # Inspired by steam
        # https://github.com/NixOS/nixpkgs/blob/master/pkgs/by-name/st/steam/package.nix#L36-L85
        pkgs.networkmanager
        pkgs.vulkan-loader
        pkgs.libgbm
        pkgs.libdrm
        pkgs.libxcrypt
        pkgs.coreutils
        pkgs.pciutils
        pkgs.zenity
        # glibc_multi.bin # Seems to cause issue in ARM

        # # Without these it silently fails
        pkgs.libxinerama
        pkgs.libxcursor
        pkgs.libxrender
        pkgs.libxscrnsaver
        pkgs.libxi
        pkgs.libsm
        pkgs.libice
        pkgs.nspr
        pkgs.nss
        pkgs.cups
        pkgs.libcap
        pkgs.SDL2
        pkgs.libusb1
        pkgs.dbus-glib
        pkgs.ffmpeg
        # Only libraries are needed from those two
        pkgs.libudev0-shim

        # needed to run unity
        pkgs.gtk3
        pkgs.icu
        pkgs.libnotify
        pkgs.gsettings-desktop-schemas
        # https://github.com/NixOS/nixpkgs/issues/72282
        # https://github.com/NixOS/nixpkgs/blob/2e87260fafdd3d18aa1719246fd704b35e55b0f2/pkgs/applications/misc/joplin-desktop/default.nix#L16
        # log in /home/leo/.config/unity3d/Editor.log
        # it will segfault when opening files if you don’t do:
        # export XDG_DATA_DIRS=/nix/store/0nfsywbk0qml4faa7sk3sdfmbd85b7ra-gsettings-desktop-schemas-43.0/share/gsettings-schemas/gsettings-desktop-schemas-43.0:/nix/store/rkscn1raa3x850zq7jp9q3j5ghcf6zi2-gtk+3-3.24.35/share/gsettings-schemas/gtk+3-3.24.35/:$XDG_DATA_DIRS
        # other issue: (Unity:377230): GLib-GIO-CRITICAL **: 21:09:04.706: g_dbus_proxy_call_sync_internal: assertion 'G_IS_DBUS_PROXY (proxy)' failed

        # Verified games requirements
        pkgs.libxt
        pkgs.libxmu
        pkgs.libogg
        pkgs.libvorbis
        pkgs.SDL
        pkgs.SDL2_image
        pkgs.glew_1_10
        pkgs.libidn
        pkgs.tbb

        # Other things from runtime
        pkgs.flac
        pkgs.freeglut
        pkgs.libjpeg
        pkgs.libpng
        pkgs.libsamplerate
        pkgs.libmikmod
        pkgs.libtheora
        pkgs.libtiff
        pkgs.pixman
        pkgs.speex
        pkgs.SDL_image
        pkgs.SDL_ttf
        pkgs.SDL_mixer
        pkgs.SDL2_ttf
        pkgs.SDL2_mixer
        pkgs.libcaca
        pkgs.libcanberra
        pkgs.libgcrypt
        pkgs.libvpx
        pkgs.librsvg
        pkgs.libxft
        pkgs.libvdpau
        # ...
        # Some more libraries that I needed to run programs
        pkgs.pango
        pkgs.cairo
        pkgs.atk
        pkgs.gdk-pixbuf
        pkgs.fontconfig
        pkgs.freetype
        pkgs.dbus
        pkgs.alsa-lib
        pkgs.expat
        # for blender
        pkgs.libxkbcommon

        pkgs.libxcrypt-legacy # For natron
        pkgs.libGLU # For natron

        # Appimages need fuse, e.g. https://musescore.org/fr/download/musescore-x86_64.AppImage
        pkgs.fuse
        pkgs.e2fsprogs

        # darktable nightly AppImage https://github.com/darktable-org/darktable/releases
        pkgs.gmp

        # RapidRaw
        pkgs.harfbuzz
        pkgs.libgpg-error
        # https://github.com/xournalpp/xournalpp/releases/download/v1.2.4/xournalpp-1.2.4-x86_64.AppImage
        pkgs.fribidi
        pkgs.librsvg
        # https://github.com/nix-community/nix-ld/issues/95#issuecomment-3041993870
        (pkgs.runCommand "librsvg" { } ''
          mkdir -p $out/lib/gdk-pixbuf-2.0/2.10.0/loaders
          ln -s "${pkgs.librsvg}/lib/gdk-pixbuf-2.0/2.10.0/loaders/libpixbufloader_svg.so" "$out/lib/libpixbufloader-svg.so"
        '')

        # pdfmastereditor
        pkgs.sane-backends
        pkgs.pkcs11helper

        # Qt6 requires this (e.g. used in zxlive)
        pkgs.libpulseaudio
        pkgs.krb5
        pkgs.libxcb-cursor
        pkgs.libxcb-wm
        pkgs.libxcb-util
        pkgs.libxcb-image
        pkgs.libxcb-keysyms
        pkgs.libxcb-render-util
      ];
    };
}
